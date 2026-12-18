#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="485"
SKILL_SLUG="ceo-business-model-canvas-pivot"
REPO_URL="https://github.com/vbc-official/ceo-business-model-canvas-pivot.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Bức tranh BMC hiện tại" "Mô tả 9 khối hiện hành: Phân khúc KH, Giá trị cốt lõi, Kênh, Quan hệ KH, Dòng doanh thu, Nguồn lực, Hoạt động, Đối tác, Cấu trúc chi phí."
  printf '  - %s: %s\n' "Chỉ số Unit Economics 6 tháng gần nhất" "CAC, LTV, tỷ lệ chuyển đổi (Conversion Rate), biên lợi nhuận gộp và tỷ lệ rời bỏ (Churn Rate)."
  printf '  - %s: %s\n' "Phản hồi định tính từ khách hàng" "Lý do khách hàng từ chối mua hoặc ngừng gia hạn dịch vụ sau lần đầu."
  printf '  - %s: %s\n' "Runway tiền mặt còn lại" "Số tháng công ty còn đủ tiền để thử nghiệm mô hình mới trước khi cạn vốn."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng chẩn đoán Business Model Canvas (Trước và Sau khi điều chỉnh)."
  printf '%s\n' "2. [ ] Báo cáo phân tích Unit Economics (LTV, CAC, Biên gộp, Churn) theo phân khúc."
  printf '%s\n' "3. [ ] Kế hoạch thử nghiệm giả thuyết Pivot 30-45 ngày kèm ngưỡng đo lường thành công."
  printf '%s\n' "4. [ ] Thông báo định hướng và tái phân bổ ngân sách cho đội ngũ điều hành."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
