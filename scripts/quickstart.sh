#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="164"
SKILL_SLUG="mkt-pr-press-release-vietnam"
REPO_URL="https://github.com/vbc-official/mkt-pr-press-release-vietnam.git"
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
  printf '  - %s: %s\n' "Sự kiện / Thông tin công bố" "Sự kiện gì, diễn ra khi nào, ở đâu, các bên tham gia và ý nghĩa đối với thị trường/người tiêu dùng."
  printf '  - %s: %s\n' "Loại tài liệu" "Thông cáo báo chí (gửi phóng viên tự biên tập) hay Bài PR đăng trọn gói (Advertorial)."
  printf '  - %s: %s\n' "Phát ngôn lãnh đạo (Quotes)" "Họ tên, chức danh chính xác của người phát ngôn và thông điệp cốt lõi muốn nhấn mạnh."
  printf '  - %s: %s\n' "Tư liệu đính kèm (Boilerplate & Media Kit)" "Đoạn giới thiệu chuẩn về doanh nghiệp (About Us), số liệu xác thực, ảnh/video chất lượng cao."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bản Thông cáo báo chí hoặc Bài PR hoàn chỉnh đúng chuẩn báo chí Việt Nam."
  printf '%s\n' "2. [ ] 2-3 phương án Tiêu đề + Sa-pô phù hợp từng nhóm báo (Kinh tế, Công nghệ, Đời sống)."
  printf '%s\n' "3. [ ] Đoạn Boilerplate chuẩn hóa và Bộ chú thích ảnh (Photo Captions)."
  printf '%s\n' "4. [ ] Checklist rà soát tính khách quan, chức danh và tuân thủ Luật Báo chí / Luật Quảng cáo."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Xác định Góc độ báo chí (News Hook) và Loại bỏ văn phong quảng cáo"
  printf '   - %s\n' "Tìm điểm mới, tính thời sự hoặc lợi ích xã hội/ngành hàng của sự kiện thay vì viết như tờ rơi bán hàng."
  printf '   - %s\n' "Loại bỏ các tính từ cảm tính ('siêu phẩm', 'đỉnh cao', 'số 1 thế giới') mà thay bằng dữ kiện, con số và chứng nhận kiểm chứng được."
  printf '%s\n' "2. Soạn Tiêu đề và Đoạn mở đầu (Lead) theo chuẩn 5W1H"
  printf '   - %s\n' "Viết tiêu đề báo chí khách quan, hàm súc (10-16 từ), nêu bật sự kiện chính hoặc con số ấn tượng nhất."
  printf '   - %s\n' "Viết đoạn Lead (50-80 từ) trả lời ngay: Ai (Who) - Làm gì (What) - Khi nào (When) - Ở đâu (Where) - Tại sao quan trọng (Why)."
  printf '%s\n' "3. Triển khai Thân bài theo Kim tự tháp ngược và Chèn Phát ngôn"
  printf '   - %s\n' "Sắp xếp thông tin theo thứ tự giảm dần mức độ quan trọng: Chi tiết cốt lõi -> Bối cảnh/Số liệu thị trường -> Chi tiết bổ sung."
  printf '   - %s\n' "Chèn 1-2 đoạn trích dẫn nguyên văn (Quote) của lãnh đạo doanh nghiệp hoặc đối tác để tạo chiều sâu quan điểm và tính xác thực."
  printf '%s\n' "4. Hoàn thiện phần Giới thiệu doanh nghiệp (Boilerplate) và Đầu mối liên hệ"
  printf '   - %s\n' "Đặt đoạn Boilerplate ngắn gọn (80-100 từ) mô tả lịch sử, quy mô và lĩnh vực của doanh nghiệp ở cuối thông cáo."
  printf '   - %s\n' "Ghi rõ thông tin đầu mối truyền thông (Media Contact: Tên, Chức vụ, Email, Điện thoại liên hệ báo chí) và dấu hiệu kết thúc `###` (với Thông cáo báo chí)."
  printf '%s\n' "5. Kiểm tra pháp lý và Chuẩn bị Bộ Media Kit đi kèm"
  printf '   - %s\n' "Rà soát tính chính xác của tên cơ quan, chức danh đối tác, số liệu tài chính và các tuyên bố tuân thủ Luật Quảng cáo 2026."
  printf '   - %s\n' "Đóng gói kèm 3-5 ảnh sự kiện/sản phẩm độ phân giải cao có chú thích ảnh (Caption) rõ ràng."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Cấu trúc Chuẩn Thông cáo báo chí Việt Nam: Nhãn [THÔNG CÁO BÁO CHÍ] + Địa danh, Ngày tháng -> Tiêu đề + Sa-pô (Lead 5W1H) -> Thân bài + Quote -> Boilerplate (Về chúng tôi) -> Thông tin liên hệ báo chí."
  printf '  * %s\n' "Quy tắc Khách quan Ngôi thứ ba: Toàn bộ Thông cáo báo chí viết ở ngôi thứ ba ('Công ty X công bố...', 'Theo ông A...'), tuyệt đối không dùng 'chúng tôi' trừ phần Quote."
  printf '  * %s\n' "Độ dài chuẩn: Thông cáo báo chí 400-600 từ (gọn trong 1-1.5 trang A4); Bài PR chuyên sâu 800-1.200 từ."
    ;;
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
