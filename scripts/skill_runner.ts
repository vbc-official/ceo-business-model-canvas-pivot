import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
