#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 /path/to/Evironmetrics----Corrected-3-audit-clone" >&2
  exit 2
fi

source_repo=$1
project_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source_commit=c0bfccaa7cec698c016626ee30187f18a56d495c

if [[ ! -d "$source_repo/.git" ]]; then
  echo "not a Git repository: $source_repo" >&2
  exit 2
fi

git -C "$source_repo" cat-file -e "${source_commit}^{commit}"

entries=(
  "Figures/manuscript/site_context_usgs.png|figures/ch03-environ/site_context_usgs.png|eeef68672852e4a5362455147b84212ca5bd28d02f9774bb40bdc2a495dc8d8c|eeef68672852e4a5362455147b84212ca5bd28d02f9774bb40bdc2a495dc8d8c"
  "Figures/manuscript/predictive_synthesis_2022_12_25.pdf|figures/ch03-environ/predictive_synthesis_2022_12_25.pdf|48fc5c19a82454783826f1750676c4461ec6e648f1d11fd44774dd8a76dba9eb|48fc5c19a82454783826f1750676c4461ec6e648f1d11fd44774dd8a76dba9eb"
  "Figures/manuscript/no_refit_quantile_reliability.png|figures/ch03-environ/no_refit_quantile_reliability.png|c0097bd2684b17565c328871d08c3b0ee7117cf2be3d5fb9833906f885e8d4e6|c0097bd2684b17565c328871d08c3b0ee7117cf2be3d5fb9833906f885e8d4e6"
  "Figures/manuscript/historical_summary_dry_period.png|figures/ch03-environ/historical_summary_dry_period.png|5e89ea1cd49566adfd8b27cef10723d4babf834178ae8e770bef3996e5e57a78|5e89ea1cd49566adfd8b27cef10723d4babf834178ae8e770bef3996e5e57a78"
  "Figures/manuscript/historical_summary_wet_period.png|figures/ch03-environ/historical_summary_wet_period.png|c81b3cc77c9a230ac1bfa94430a4820e8046b3eb1bdf730a76de2a624a5f18c4|c81b3cc77c9a230ac1bfa94430a4820e8046b3eb1bdf730a76de2a624a5f18c4"
  "tables/compact_publication/main_quantile_loss.tex|tables/ch03-environ/corrected3/main_quantile_loss.tex|7c1a3c228a745a4c1770eac7f3aa70b7333395b6ef750b2c4deacfbdd667a5b7|3f4a91355b4ebc8f102f4f38b7dd2d3f06471aca9e4ce3eec953220abb21e0ef"
  "tables/compact_publication/si_origin_crps.tex|tables/ch03-environ/corrected3/si_origin_crps.tex|7788901838b02db4605c4bd9fc3fae8f98b4e53882df09a0de6f115e81483bb4|897cc480c859f29df7528d637e650c5a464eadc8a9d759ec8296f09d414ea151"
  "tables/compact_publication/si_component_comparison.tex|tables/ch03-environ/corrected3/si_component_comparison.tex|e30b9dd76cfe68320f8128a4d9bd746747a8c4addd43b1db4e86f9494351e266|e30b9dd76cfe68320f8128a4d9bd746747a8c4addd43b1db4e86f9494351e266"
  "tables/compact_publication/si_discharge_score.tex|tables/ch03-environ/corrected3/si_discharge_score.tex|cefddc0abfb2a78f058ced16ae3a28c155c158616494e12c710dbcd833d9af80|6e77130d4aa4c4b83555f99a91429a125ab1eccb5bc32aa9e9b0f825581a643c"
)

temporary_dir=$(mktemp -d)
trap 'rm -rf "$temporary_dir"' EXIT

for entry in "${entries[@]}"; do
  IFS='|' read -r source_path destination source_sha256 destination_sha256 <<< "$entry"
  temporary_file="$temporary_dir/$(basename "$destination")"
  git -C "$source_repo" show "${source_commit}:${source_path}" > "$temporary_file"
  actual_sha256=$(sha256sum "$temporary_file" | awk '{print $1}')
  if [[ "$actual_sha256" != "$source_sha256" ]]; then
    echo "hash mismatch for $source_path" >&2
    exit 1
  fi
  case "$destination" in
    tables/ch03-environ/corrected3/si_discharge_score.tex)
      perl -ni -e 'print unless /^N-M-T1\s*&/' "$temporary_file"
      perl -0pi -e 's/\\begin\{tabular\}\{lrrrr\}/\\resizebox{\\textwidth}{!}{%\n\\begin{tabular}{lrrrr}/; s/\\end\{tabular\}\n\\begin\{tablenotes\}/\\end{tabular}%\n}\n\\begin{tablenotes}/' "$temporary_file"
      ;;&
    tables/ch03-environ/corrected3/main_quantile_loss.tex|tables/ch03-environ/corrected3/si_origin_crps.tex|tables/ch03-environ/corrected3/si_discharge_score.tex)
      perl -0pi -e '
        s/; U and M denote one and multiple observation sources\. T1 retains the transfer contribution at forecast leads and T0 omits it\./. \\begin{advisorrevision}U uses gauge discharge and transfer covariates.\nM adds retrospective and issued GloFAS\/NWS discharge.\nT1 retains and T0 omits the transfer contribution at forecast leads.\\end{advisorrevision}/
          or die "expected the original forecast configuration note\n";
      ' "$temporary_file"
      ;;
  esac
  actual_destination_sha256=$(sha256sum "$temporary_file" | awk '{print $1}')
  if [[ "$actual_destination_sha256" != "$destination_sha256" ]]; then
    echo "destination hash mismatch for $destination" >&2
    exit 1
  fi
  mkdir -p "$project_root/$(dirname "$destination")"
  install -m 0644 "$temporary_file" "$project_root/$destination"
  echo "$destination  $actual_destination_sha256"
done

# The dissertation groups the unchanged aggregate values by forecast
# information set.  Verify both the fixed source and the recorded thesis
# derivative without overwriting that editorial organization.
aggregate_source=tables/compact_publication/main_aggregate.tex
aggregate_destination=tables/ch03-environ/corrected3/main_aggregate.tex
aggregate_source_sha256=794bd770af9e8628513f70943cd7f991535673f7905edcc793ecacc0a979f991
aggregate_destination_sha256=a0bdecb7a6671e9c2330a0fe55cc088b061079a9e1f4db155e3d41d9fcb9dd72
aggregate_temporary="$temporary_dir/main_aggregate.source.tex"
git -C "$source_repo" show "${source_commit}:${aggregate_source}" > "$aggregate_temporary"
actual_aggregate_source_sha256=$(sha256sum "$aggregate_temporary" | awk '{print $1}')
if [[ "$actual_aggregate_source_sha256" != "$aggregate_source_sha256" ]]; then
  echo "hash mismatch for $aggregate_source" >&2
  exit 1
fi
actual_aggregate_destination_sha256=$(
  sha256sum "$project_root/$aggregate_destination" | awk '{print $1}'
)
if [[ "$actual_aggregate_destination_sha256" != "$aggregate_destination_sha256" ]]; then
  echo "destination hash mismatch for $aggregate_destination" >&2
  exit 1
fi
echo "$aggregate_destination  $actual_aggregate_destination_sha256 (verified thesis adaptation)"

calibration_source=tables/compact_publication/main_calibration.tex
calibration_destination=tables/ch03-environ/corrected3/main_calibration.tex
calibration_source_sha256=104f62fbed21cd05724a87d7d1b73943a66469d3df8b0ded001e2d5f9da95838
calibration_destination_sha256=fb15dba7cba6c6ee27b315b84aa0b2eec228ebdcae270fe2d5cc848276100e93
calibration_temporary="$temporary_dir/main_calibration.source.tex"
git -C "$source_repo" show "${source_commit}:${calibration_source}" > "$calibration_temporary"
actual_calibration_source_sha256=$(sha256sum "$calibration_temporary" | awk '{print $1}')
if [[ "$actual_calibration_source_sha256" != "$calibration_source_sha256" ]]; then
  echo "hash mismatch for $calibration_source" >&2
  exit 1
fi
actual_calibration_destination_sha256=$(
  sha256sum "$project_root/$calibration_destination" | awk '{print $1}'
)
if [[ "$actual_calibration_destination_sha256" != "$calibration_destination_sha256" ]]; then
  echo "destination hash mismatch for $calibration_destination" >&2
  exit 1
fi
echo "$calibration_destination  $actual_calibration_destination_sha256 (verified thesis adaptation)"

# The fitted-parameter tables are readable dissertation projections of the
# authoritative selected-fit CSVs. Verify every rounded median and interval
# endpoint without making the dissertation build depend on an external clone.
parameter_entries=(
  "gamma|artifacts/representative_selected_model_2022_12_25/gamma_summary.csv|tables/ch03-environ/corrected3/appendix_gamma_summary.tex|def2439211e9db70077da9b6bca9c8cb4d375615c6d7c4d6c8121ae0f9c4bf59|4de12b2fd81b5894cd2829d92ee0d2e060d1caad910dcded0d4fc7071ee258e4"
  "sigma|artifacts/representative_selected_model_2022_12_25/sigma_summary.csv|tables/ch03-environ/corrected3/appendix_sigma_summary.tex|9c914511690ad29fc5d7e6b86cabc41792f58c35efaf07eba7b6c8fca965f910|171770288e8eaf56459fb9059981dcb9fb9cc0d656ed7ab6e3191dec854ff63a"
)

for entry in "${parameter_entries[@]}"; do
  IFS='|' read -r parameter source_path destination source_sha256 destination_sha256 <<< "$entry"
  source_csv="$temporary_dir/${parameter}_summary.csv"
  git -C "$source_repo" show "${source_commit}:${source_path}" > "$source_csv"
  actual_source_sha256=$(sha256sum "$source_csv" | awk '{print $1}')
  if [[ "$actual_source_sha256" != "$source_sha256" ]]; then
    echo "hash mismatch for $source_path" >&2
    exit 1
  fi
  actual_destination_sha256=$(sha256sum "$project_root/$destination" | awk '{print $1}')
  if [[ "$actual_destination_sha256" != "$destination_sha256" ]]; then
    echo "destination hash mismatch for $destination" >&2
    exit 1
  fi
  python3.11 - "$source_csv" "$project_root/$destination" <<'PY'
import csv
import sys
from pathlib import Path

source = Path(sys.argv[1])
destination = Path(sys.argv[2])
rows = list(csv.DictReader(source.open(encoding="utf-8")))
if len(rows) != 21:
    raise SystemExit(f"expected 21 parameter rows in {source}, found {len(rows)}")
text = destination.read_text(encoding="utf-8")
for quantile in (5, 20, 35, 50, 65, 80, 95):
    for source_name in ("USGS", "GLOFAS", "NWS"):
        row = next(
            item
            for item in rows
            if int(item["quantile"]) == quantile and item["source"] == source_name
        )
        expected = (
            f"${float(row['center']):.4f}$\\\\"
            f"$[{float(row['q2_5']):.4f},\\ {float(row['q97_5']):.4f}]$"
        )
        if expected not in text:
            raise SystemExit(
                f"missing rounded {row['stat']} entry for {source_name} at {quantile}"
            )
PY
  echo "$destination  $actual_destination_sha256 (verified 21-row thesis projection)"
done
