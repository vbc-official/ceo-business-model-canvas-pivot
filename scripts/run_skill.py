#!/usr/bin/env python3
"""Python runner and input validator for ceo-business-model-canvas-pivot."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "485",
  "slug": "ceo-business-model-canvas-pivot",
  "title": "Rà soát Business Model Canvas và quyết định xoay trục mô hình kinh doanh",
  "description": "Chẩn đoán sức khỏe mô hình kinh doanh hiện tại qua 9 khối Business Model Canvas (BMC), kiểm tra Unit Economics và áp dụng khung quyết định Pivot hay Persevere (xoay trục hay kiên trì) dựa trên dữ liệu thực nghiệm.",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Bức tranh BMC hiện tại",
      "detail": "Mô tả 9 khối hiện hành: Phân khúc KH, Giá trị cốt lõi, Kênh, Quan hệ KH, Dòng doanh thu, Nguồn lực, Hoạt động, Đối tác, Cấu trúc chi phí."
    },
    {
      "field": "Chỉ số Unit Economics 6 tháng gần nhất",
      "detail": "CAC, LTV, tỷ lệ chuyển đổi (Conversion Rate), biên lợi nhuận gộp và tỷ lệ rời bỏ (Churn Rate)."
    },
    {
      "field": "Phản hồi định tính từ khách hàng",
      "detail": "Lý do khách hàng từ chối mua hoặc ngừng gia hạn dịch vụ sau lần đầu."
    },
    {
      "field": "Runway tiền mặt còn lại",
      "detail": "Số tháng công ty còn đủ tiền để thử nghiệm mô hình mới trước khi cạn vốn."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Ánh xạ và chẩn đoán 9 khối Business Model Canvas",
      "actions": [
        "Điền trung thực thực trạng 9 khối BMC hiện tại (dựa trên dữ liệu thực tế, không dựa trên giả định mơ ước).",
        "Đánh dấu các khối đang bị đứt gãy hoặc mất cân đối (ví dụ: Giá trị cốt lõi không giải quyết nỗi đau đủ lớn, hoặc Cấu trúc chi phí phình to so với Dòng doanh thu)."
      ]
    },
    {
      "stepTitle": "Kiểm tra sức khỏe Unit Economics và Product-Market Fit",
      "actions": [
        "Tính toán tỷ lệ LTV / CAC, thời gian hoàn vốn CAC (CAC Payback Period) và biên lợi nhuận gộp theo từng phân khúc khách hàng.",
        "Xác định xem vấn đề nằm ở Kênh phân phối/Vận hành (có thể tối ưu) hay nằm ở Giá trị cốt lõi/Phân khúc khách hàng (cần xoay trục)."
      ]
    },
    {
      "stepTitle": "Lựa chọn loại hình Pivot phù hợp (nếu quyết định xoay trục)",
      "actions": [
        "Đánh giá các phương án Pivot phổ biến: Customer Segment Pivot (đổi tệp khách hàng, ví dụ B2C sang B2B), Value Capture Pivot (đổi mô hình thu tiền từ bán đứt sang thuê bao), Zoom-in Pivot (tách 1 tính năng được yêu thích nhất thành sản phẩm chính), Channel Pivot (đổi kênh phân phối).",
        "Chọn 01 phương án Pivot khả thi nhất phù hợp với nguồn lực lõi và Runway còn lại."
      ]
    },
    {
      "stepTitle": "Thiết kế thử nghiệm kiểm chứng giả thuyết mới trong 30-45 ngày",
      "actions": [
        "Đặt ra 2-3 giả thuyết rủi ro nhất của mô hình mới và thiết kế thử nghiệm chi phí thấp (Smoke Test, Pre-order, Pilot có trả phí).",
        "Quy định trước ngưỡng thành công (Success Criteria) rõ ràng bằng con số để tránh tự lừa dối bản thân."
      ]
    },
    {
      "stepTitle": "Ra quyết định chính thức và tái phân bổ nguồn lực",
      "actions": [
        "Nếu thử nghiệm đạt ngưỡng: thông báo chính thức với đội ngũ và cổ đông, cắt bỏ mảng cũ kém hiệu quả và dồn toàn lực sang mô hình mới.",
        "Nếu không đạt: dừng thử nghiệm nhanh, bảo toàn tiền mặt hoặc thử phương án Pivot dự phòng tiếp theo."
      ]
    }
  ],
  "rules": [
    "Tỷ lệ vàng Unit Economics bền vững: LTV / CAC >= 3.0 và thời gian hoàn vốn CAC (CAC Payback) <= 12 tháng.",
    "Quy tắc Runway tối thiểu khi Pivot: Chỉ thực hiện Pivot lớn khi Runway còn >= 4-6 tháng để đủ thời gian kiểm chứng và gọi vốn/tạo dòng tiền.",
    "Định nghĩa Pivot chuẩn: Thay đổi chiến lược hoặc cấu trúc mô hình kinh doanh nhưng vẫn giữ nguyên tầm nhìn cốt lõi và tận dụng bài học đã tích lũy."
  ],
  "pitfalls": [
    "Xoay trục quá vội vàng chỉ sau vài tuần vì cảm tính hoặc thiếu kiên nhẫn thực thi bán hàng.",
    "Ngược lại, cố chấp (Persevere) đổ thêm tiền quảng cáo vào một mô hình có LTV < CAC với hy vọng 'lớn lên sẽ có lãi'.",
    "Xoay trục nửa vời: vừa làm mô hình mới vừa ôm khư khư mô hình cũ khiến nguồn lực bị xé lẻ."
  ],
  "checklist": [
    "Bảng chẩn đoán Business Model Canvas (Trước và Sau khi điều chỉnh).",
    "Báo cáo phân tích Unit Economics (LTV, CAC, Biên gộp, Churn) theo phân khúc.",
    "Kế hoạch thử nghiệm giả thuyết Pivot 30-45 ngày kèm ngưỡng đo lường thành công.",
    "Thông báo định hướng và tái phân bổ ngân sách cho đội ngũ điều hành."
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
