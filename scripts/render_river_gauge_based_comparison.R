#!/usr/bin/env Rscript

# Render the post-defense gauge-based forecast comparison from immutable,
# already computed Corrected-3 prediction matrices.  This script performs no
# model fitting, forecasting, resampling, or scientific-source modification.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) {
  stop("Usage: Rscript scripts/render_river_gauge_based_comparison.R ARTICLE_ROOT OUTPUT.png")
}

article_root <- normalizePath(args[[1L]], mustWork = TRUE)
output_path <- normalizePath(dirname(args[[2L]]), mustWork = TRUE)
output_path <- file.path(output_path, basename(args[[2L]]))

required_packages <- c("digest", "ggplot2", "patchwork")
for (package in required_packages) {
  if (!requireNamespace(package, quietly = TRUE)) {
    stop(sprintf("Required R package is unavailable: %s", package))
  }
}

expected_commit <- "c0bfccaa7cec698c016626ee30187f18a56d495c"
commit <- system2(
  "git", c("-C", article_root, "rev-parse", "HEAD"),
  stdout = TRUE, stderr = TRUE
)
if (length(commit) != 1L || !identical(trimws(commit), expected_commit)) {
  stop("Corrected-3 checkout is not at the fixed dissertation source commit")
}

source_status <- system2(
  "git", c("-C", article_root, "status", "--porcelain"),
  stdout = TRUE, stderr = TRUE
)
if (length(source_status) != 0L) {
  stop("Corrected-3 checkout is dirty; refusing to render from an ambiguous source tree")
}

inputs <- c(
  al = "artifacts/no_refit_revision/inputs/predictions/20221225__AL-U-T1.rds",
  exal = "artifacts/no_refit_revision/inputs/predictions/20221225__exAL-U-T1.rds",
  verification = "artifacts/no_refit_revision/inputs/usgs_verification.csv",
  history = "artifacts/predictive_synthesis_figures/inputs/20221225/retros_post_adapter.csv",
  registry = "artifacts/no_refit_revision/inputs/representations.csv"
)
expected_hashes <- c(
  al = "b7de58f982ad73ec8efeeb006b311d33d17db8b940ce72f32c32821246d12798",
  exal = "2c60deb8b6e02addb9a7fcad35cc7d119369041968b96039a73693116849d4ce",
  verification = "acab96303293f2e6b396fcb49270b549df07b8290134de8bec55ff687612465c",
  history = "544108dc35b258df2bda49ebfbba4d979cffc1c3941ddcf8f8a0b49300f12d0e",
  registry = "948d46e27c40ca00ab19e5bfdabbb15cab75d6987d336455675c7aef56a73e31"
)

paths <- stats::setNames(file.path(article_root, unname(inputs)), names(inputs))
if (!all(file.exists(paths))) stop("One or more fixed Corrected-3 inputs are missing")
actual_hashes <- vapply(paths, digest::digest, character(1L), algo = "sha256", file = TRUE)
if (!identical(unname(actual_hashes), unname(expected_hashes))) {
  stop("One or more fixed Corrected-3 inputs failed the SHA-256 check")
}

origin <- as.Date("2022-12-25")
forecast_dates <- origin + seq_len(28L)
models <- data.frame(
  key = c("al", "exal"),
  id = c("AL-U-T1", "exAL-U-T1"),
  title = c(
    "(a) Asymmetric Laplace synthesis (AL-U-T1)",
    "(b) Extended asymmetric Laplace synthesis (exAL-U-T1)"
  ),
  n = c(2000L, 2000L),
  stringsAsFactors = FALSE
)

registry <- utils::read.csv(paths[["registry"]], stringsAsFactors = FALSE)
selected <- registry[
  registry$origin_date == "2022-12-25" & registry$model_id %in% models$id,
  , drop = FALSE
]
selected <- selected[match(models$id, selected$model_id), , drop = FALSE]
if (
  nrow(selected) != 2L || anyNA(selected$model_id) ||
  !identical(selected$model_id, models$id) ||
  !identical(as.integer(selected$available_leads), rep(28L, 2L)) ||
  !identical(as.integer(selected$n_values_nominal), models$n) ||
  !identical(selected$source_scale, rep("log1p_cms", 2L))
) {
  stop("The fixed representation registry does not match the requested comparison")
}

verification <- utils::read.csv(paths[["verification"]], stringsAsFactors = FALSE)
verification$date <- as.Date(verification$date)
verification <- verification[match(forecast_dates, verification$date), , drop = FALSE]
if (anyNA(verification$date) || !identical(verification$date, forecast_dates)) {
  stop("The fixed USGS verification series does not contain the 28 target dates")
}
if (!isTRUE(all.equal(expm1(verification$Y), verification$discharge_cms, tolerance = 1e-12))) {
  stop("USGS verification scales disagree")
}

history <- utils::read.csv(paths[["history"]], stringsAsFactors = FALSE, check.names = FALSE)
history$Date <- as.Date(history$Date)
expected_history_dates <- origin + (-18L:0L)
if (
  nrow(history) != 19L || !identical(history$Date, expected_history_dates) ||
  any(!is.finite(history$USGS))
) {
  stop("The fixed USGS history is incomplete or misordered")
}

summaries <- lapply(seq_len(nrow(models)), function(index) {
  model <- models[index, ]
  values <- readRDS(paths[[model$key]])
  if (
    !is.matrix(values) || !is.numeric(values) ||
    !identical(dim(values), c(model$n, 28L)) || any(!is.finite(values))
  ) {
    stop(sprintf("Invalid saved prediction matrix for %s", model$id))
  }
  intervals <- t(apply(
    values, 2L, stats::quantile,
    probs = c(0.025, 0.975), type = 8L, names = FALSE
  ))
  data.frame(
    date = forecast_dates,
    model_id = model$id,
    panel_title = model$title,
    predictive_mean = colMeans(values),
    lower = intervals[, 1L],
    upper = intervals[, 2L],
    stringsAsFactors = FALSE
  )
})

history_plot <- data.frame(date = history$Date, value = history$USGS)
verification_plot <- data.frame(date = verification$date, value = verification$Y)
reference_levels <- c(log1p(181.7772), log1p(428.7728))
reference_labels <- data.frame(
  date = rep(max(forecast_dates), 2L),
  value = reference_levels,
  label = c("Lower flow reference", "Upper flow reference"),
  stringsAsFactors = FALSE
)

colors <- c(
  "USGS history" = "#238B45",
  "USGS verification" = "#C62828",
  "Predictive mean" = "#8C2D5B"
)
line_types <- c(
  "USGS history" = "solid",
  "USGS verification" = "dashed",
  "Predictive mean" = "solid"
)

make_panel <- function(summary, index) {
  show_x <- index == nrow(models)
  ggplot2::ggplot() +
    ggplot2::geom_hline(
      yintercept = reference_levels, color = "#607080",
      linewidth = 0.30, linetype = "dashed"
    ) +
    ggplot2::geom_ribbon(
      data = summary,
      ggplot2::aes(x = date, ymin = lower, ymax = upper,
                   fill = "Pointwise central 95% predictive interval"),
      alpha = 0.62, color = NA
    ) +
    ggplot2::geom_line(
      data = history_plot,
      ggplot2::aes(x = date, y = value, color = "USGS history",
                   linetype = "USGS history"),
      linewidth = 0.62
    ) +
    ggplot2::geom_point(
      data = history_plot,
      ggplot2::aes(x = date, y = value, color = "USGS history"),
      size = 1.35
    ) +
    ggplot2::geom_line(
      data = verification_plot,
      ggplot2::aes(x = date, y = value, color = "USGS verification",
                   linetype = "USGS verification"),
      linewidth = 0.62
    ) +
    ggplot2::geom_point(
      data = verification_plot,
      ggplot2::aes(x = date, y = value, color = "USGS verification"),
      shape = 21L, fill = "white", stroke = 0.55, size = 1.55
    ) +
    ggplot2::geom_line(
      data = summary,
      ggplot2::aes(x = date, y = predictive_mean, color = "Predictive mean",
                   linetype = "Predictive mean"),
      linewidth = 0.78
    ) +
    ggplot2::geom_vline(
      xintercept = origin, color = "#5F6B78",
      linewidth = 0.40, linetype = "dotted"
    ) +
    ggplot2::geom_text(
      data = reference_labels,
      ggplot2::aes(x = date, y = value, label = label),
      inherit.aes = FALSE, hjust = 1.02, vjust = -0.3,
      size = 2.6, color = "#4A5568", fontface = "italic"
    ) +
    ggplot2::scale_color_manual(values = colors, breaks = names(colors)) +
    ggplot2::scale_linetype_manual(values = line_types, breaks = names(line_types)) +
    ggplot2::scale_fill_manual(
      values = c("Pointwise central 95% predictive interval" = "#F2B6CF")
    ) +
    ggplot2::scale_x_date(
      limits = as.Date(
        c(min(expected_history_dates) - 1L, max(forecast_dates) + 1L),
        origin = "1970-01-01"
      ),
      breaks = as.Date(c("2022-12-08", "2022-12-22", "2023-01-05", "2023-01-19")),
      date_labels = "%b %d",
      expand = ggplot2::expansion(mult = 0)
    ) +
    ggplot2::scale_y_continuous(
      limits = c(-0.1, 6.5), breaks = c(0, 2, 4, 6),
      expand = ggplot2::expansion(mult = 0)
    ) +
    ggplot2::labs(
      title = summary$panel_title[[1L]],
      x = if (show_x) "Date" else NULL,
      y = expression("River flow  " * log(1+x))
    ) +
    ggplot2::theme_minimal(base_family = "DejaVu Sans", base_size = 9) +
    ggplot2::theme(
      plot.background = ggplot2::element_rect(fill = "white", color = NA),
      panel.background = ggplot2::element_rect(fill = "white", color = NA),
      panel.grid.major = ggplot2::element_line(color = "#DCE3EA", linewidth = 0.30),
      panel.grid.minor = ggplot2::element_blank(),
      axis.title = ggplot2::element_text(size = 8.5, face = "bold", color = "#243B53"),
      axis.text = ggplot2::element_text(size = 7.6, color = "#25364D"),
      axis.text.x = if (show_x) ggplot2::element_text() else ggplot2::element_blank(),
      axis.ticks.x = if (show_x) ggplot2::element_line() else ggplot2::element_blank(),
      plot.title = ggplot2::element_text(size = 9.2, face = "bold", color = "#18202A", hjust = 0),
      legend.position = "none",
      legend.title = ggplot2::element_blank(),
      legend.text = ggplot2::element_text(size = 7.6),
      legend.key.width = grid::unit(17, "pt"),
      plot.margin = ggplot2::margin(3, 5, 2, 3)
    )
}

panels <- lapply(seq_along(summaries), function(index) make_panel(summaries[[index]], index))
combined <- patchwork::wrap_plots(panels, ncol = 1L)

grDevices::png(
  filename = output_path, width = 6.23, height = 4.55,
  units = "in", res = 300, type = "cairo", bg = "white"
)
print(combined)
invisible(grDevices::dev.off())

if (!file.exists(output_path) || file.info(output_path)$size < 10000L) {
  stop("The rendered comparison figure is missing or unexpectedly small")
}

cat(sprintf(
  paste0(
    "Rendered %s from Corrected-3 %s\n",
    "Inputs: AL=2000 values/lead; exAL=2000; 28 forecast leads\n"
  ),
  output_path, expected_commit
))
