#!/usr/bin/env python3
"""Python runner and input validator for mkt-pr-press-release-vietnam."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "164",
  "slug": "mkt-pr-press-release-vietnam",
  "title": "Viết Thông cáo báo chí và bài PR chuẩn truyền thông Việt Nam",
  "description": "Soạn thảo Thông cáo báo chí (Press Release) và bài PR đăng báo điện tử/tạp chí tại Việt Nam theo chuẩn mực báo chí, đảm bảo tính thời sự, cấu trúc kim tự tháp ngược và tuân thủ Luật Báo chí, Luật Quảng cáo.",
  "category": "SEO, Nội dung, Social & Thương hiệu",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sự kiện / Thông tin công bố",
      "detail": "Sự kiện gì, diễn ra khi nào, ở đâu, các bên tham gia và ý nghĩa đối với thị trường/người tiêu dùng."
    },
    {
      "field": "Loại tài liệu",
      "detail": "Thông cáo báo chí (gửi phóng viên tự biên tập) hay Bài PR đăng trọn gói (Advertorial)."
    },
    {
      "field": "Phát ngôn lãnh đạo (Quotes)",
      "detail": "Họ tên, chức danh chính xác của người phát ngôn và thông điệp cốt lõi muốn nhấn mạnh."
    },
    {
      "field": "Tư liệu đính kèm (Boilerplate & Media Kit)",
      "detail": "Đoạn giới thiệu chuẩn về doanh nghiệp (About Us), số liệu xác thực, ảnh/video chất lượng cao."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định Góc độ báo chí (News Hook) và Loại bỏ văn phong quảng cáo",
      "actions": [
        "Tìm điểm mới, tính thời sự hoặc lợi ích xã hội/ngành hàng của sự kiện thay vì viết như tờ rơi bán hàng.",
        "Loại bỏ các tính từ cảm tính ('siêu phẩm', 'đỉnh cao', 'số 1 thế giới') mà thay bằng dữ kiện, con số và chứng nhận kiểm chứng được."
      ]
    },
    {
      "stepTitle": "Soạn Tiêu đề và Đoạn mở đầu (Lead) theo chuẩn 5W1H",
      "actions": [
        "Viết tiêu đề báo chí khách quan, hàm súc (10-16 từ), nêu bật sự kiện chính hoặc con số ấn tượng nhất.",
        "Viết đoạn Lead (50-80 từ) trả lời ngay: Ai (Who) - Làm gì (What) - Khi nào (When) - Ở đâu (Where) - Tại sao quan trọng (Why)."
      ]
    },
    {
      "stepTitle": "Triển khai Thân bài theo Kim tự tháp ngược và Chèn Phát ngôn",
      "actions": [
        "Sắp xếp thông tin theo thứ tự giảm dần mức độ quan trọng: Chi tiết cốt lõi -> Bối cảnh/Số liệu thị trường -> Chi tiết bổ sung.",
        "Chèn 1-2 đoạn trích dẫn nguyên văn (Quote) của lãnh đạo doanh nghiệp hoặc đối tác để tạo chiều sâu quan điểm và tính xác thực."
      ]
    },
    {
      "stepTitle": "Hoàn thiện phần Giới thiệu doanh nghiệp (Boilerplate) và Đầu mối liên hệ",
      "actions": [
        "Đặt đoạn Boilerplate ngắn gọn (80-100 từ) mô tả lịch sử, quy mô và lĩnh vực của doanh nghiệp ở cuối thông cáo.",
        "Ghi rõ thông tin đầu mối truyền thông (Media Contact: Tên, Chức vụ, Email, Điện thoại liên hệ báo chí) và dấu hiệu kết thúc `###` (với Thông cáo báo chí)."
      ]
    },
    {
      "stepTitle": "Kiểm tra pháp lý và Chuẩn bị Bộ Media Kit đi kèm",
      "actions": [
        "Rà soát tính chính xác của tên cơ quan, chức danh đối tác, số liệu tài chính và các tuyên bố tuân thủ Luật Quảng cáo 2026.",
        "Đóng gói kèm 3-5 ảnh sự kiện/sản phẩm độ phân giải cao có chú thích ảnh (Caption) rõ ràng."
      ]
    }
  ],
  "rules": [
    "Cấu trúc Chuẩn Thông cáo báo chí Việt Nam: Nhãn [THÔNG CÁO BÁO CHÍ] + Địa danh, Ngày tháng -> Tiêu đề + Sa-pô (Lead 5W1H) -> Thân bài + Quote -> Boilerplate (Về chúng tôi) -> Thông tin liên hệ báo chí.",
    "Quy tắc Khách quan Ngôi thứ ba: Toàn bộ Thông cáo báo chí viết ở ngôi thứ ba ('Công ty X công bố...', 'Theo ông A...'), tuyệt đối không dùng 'chúng tôi' trừ phần Quote.",
    "Độ dài chuẩn: Thông cáo báo chí 400-600 từ (gọn trong 1-1.5 trang A4); Bài PR chuyên sâu 800-1.200 từ."
  ],
  "pitfalls": [
    "Viết Thông cáo báo chí nhưng dùng văn phong tự khen, chèn dày đặc CTA mua hàng khiến tòa soạn từ chối đăng hoặc sửa nát bài.",
    "Đoạn Lead mở đầu dài dòng kể chuyện triết lý mà mãi đoạn thứ 3 mới nói sự kiện là gì.",
    "Ghi sai chức danh đối tác hoặc đưa số liệu chưa được phép công bố ra công chúng."
  ],
  "checklist": [
    "Bản Thông cáo báo chí hoặc Bài PR hoàn chỉnh đúng chuẩn báo chí Việt Nam.",
    "2-3 phương án Tiêu đề + Sa-pô phù hợp từng nhóm báo (Kinh tế, Công nghệ, Đời sống).",
    "Đoạn Boilerplate chuẩn hóa và Bộ chú thích ảnh (Photo Captions).",
    "Checklist rà soát tính khách quan, chức danh và tuân thủ Luật Báo chí / Luật Quảng cáo."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
