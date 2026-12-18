# Rà soát Business Model Canvas và quyết định xoay trục mô hình kinh doanh

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-business-model-canvas-pivot` | **Giấy phép:** MIT

Chẩn đoán sức khỏe mô hình kinh doanh hiện tại qua 9 khối Business Model Canvas (BMC), kiểm tra Unit Economics và áp dụng khung quyết định Pivot hay Persevere (xoay trục hay kiên trì) dựa trên dữ liệu thực nghiệm.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Rà soát Business Model Canvas và quyết định xoay trục mô hình kinh doanh** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp tăng trưởng doanh thu nhưng càng bán càng lỗ, hoặc chi phí thu hút khách hàng (CAC) tăng vọt không kiểm soát.
- Tỷ lệ khách hàng quay lại (Retention) thấp hoặc thị trường mục tiêu ban đầu quá nhỏ không đủ quy mô.
- Ban lãnh đạo phân vân giữa việc tiếp tục tối ưu mô hình cũ hay xoay trục sang phân khúc khách hàng, kênh bán hoặc mô hình doanh thu mới.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-business-model-canvas-pivot` để thực hiện: Rà soát Business Model Canvas và quyết định xoay trục mô hình kinh doanh."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Rà soát Business Model Canvas và quyết định xoay trục mô hình kinh doanh."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Rà soát Business Model Canvas và quyết định xoay trục mô hình kinh doanh."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Khung mô hình kinh doanh Business Model Canvas (Alexander Osterwalder & Yves Pigneur).
- Phương pháp đo lường Lean Startup (Build - Measure - Learn) và 10 loại hình Pivot chuẩn mực.
- Phân tích kinh tế đơn vị (Unit Economics: LTV, CAC, Payback Period, Gross Margin).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Bức tranh BMC hiện tại** | Mô tả 9 khối hiện hành: Phân khúc KH, Giá trị cốt lõi, Kênh, Quan hệ KH, Dòng doanh thu, Nguồn lực, Hoạt động, Đối tác, Cấu trúc chi phí. |
| **Chỉ số Unit Economics 6 tháng gần nhất** | CAC, LTV, tỷ lệ chuyển đổi (Conversion Rate), biên lợi nhuận gộp và tỷ lệ rời bỏ (Churn Rate). |
| **Phản hồi định tính từ khách hàng** | Lý do khách hàng từ chối mua hoặc ngừng gia hạn dịch vụ sau lần đầu. |
| **Runway tiền mặt còn lại** | Số tháng công ty còn đủ tiền để thử nghiệm mô hình mới trước khi cạn vốn. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bức tranh BMC hiện tại": "<Mô tả 9 khối hiện hành: Phân khúc KH, Giá trị cố>",
  "Chỉ số Unit Economics 6 tháng gần nhất": "<CAC, LTV, tỷ lệ chuyển đổi (Conversion Rate), bi>",
  "Phản hồi định tính từ khách hàng": "<Lý do khách hàng từ chối mua hoặc ngừng gia hạn >",
  "Runway tiền mặt còn lại": "<Số tháng công ty còn đủ tiền để thử nghiệm mô hì>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Ánh xạ và chẩn đoán 9 khối Business Model Canvas
  - Điền trung thực thực trạng 9 khối BMC hiện tại (dựa trên dữ liệu thực tế, không dựa trên giả định mơ ước).
  - Đánh dấu các khối đang bị đứt gãy hoặc mất cân đối (ví dụ: Giá trị cốt lõi không giải quyết nỗi đau đủ lớn, hoặc Cấu trúc chi phí phình to so với Dòng doanh thu).

### Bước 2: Kiểm tra sức khỏe Unit Economics và Product-Market Fit
  - Tính toán tỷ lệ LTV / CAC, thời gian hoàn vốn CAC (CAC Payback Period) và biên lợi nhuận gộp theo từng phân khúc khách hàng.
  - Xác định xem vấn đề nằm ở Kênh phân phối/Vận hành (có thể tối ưu) hay nằm ở Giá trị cốt lõi/Phân khúc khách hàng (cần xoay trục).

### Bước 3: Lựa chọn loại hình Pivot phù hợp (nếu quyết định xoay trục)
  - Đánh giá các phương án Pivot phổ biến: Customer Segment Pivot (đổi tệp khách hàng, ví dụ B2C sang B2B), Value Capture Pivot (đổi mô hình thu tiền từ bán đứt sang thuê bao), Zoom-in Pivot (tách 1 tính năng được yêu thích nhất thành sản phẩm chính), Channel Pivot (đổi kênh phân phối).
  - Chọn 01 phương án Pivot khả thi nhất phù hợp với nguồn lực lõi và Runway còn lại.

### Bước 4: Thiết kế thử nghiệm kiểm chứng giả thuyết mới trong 30-45 ngày
  - Đặt ra 2-3 giả thuyết rủi ro nhất của mô hình mới và thiết kế thử nghiệm chi phí thấp (Smoke Test, Pre-order, Pilot có trả phí).
  - Quy định trước ngưỡng thành công (Success Criteria) rõ ràng bằng con số để tránh tự lừa dối bản thân.

### Bước 5: Ra quyết định chính thức và tái phân bổ nguồn lực
  - Nếu thử nghiệm đạt ngưỡng: thông báo chính thức với đội ngũ và cổ đông, cắt bỏ mảng cũ kém hiệu quả và dồn toàn lực sang mô hình mới.
  - Nếu không đạt: dừng thử nghiệm nhanh, bảo toàn tiền mặt hoặc thử phương án Pivot dự phòng tiếp theo.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Tỷ lệ vàng Unit Economics bền vững: LTV / CAC >= 3.0 và thời gian hoàn vốn CAC (CAC Payback) <= 12 tháng.
- Quy tắc Runway tối thiểu khi Pivot: Chỉ thực hiện Pivot lớn khi Runway còn >= 4-6 tháng để đủ thời gian kiểm chứng và gọi vốn/tạo dòng tiền.
- Định nghĩa Pivot chuẩn: Thay đổi chiến lược hoặc cấu trúc mô hình kinh doanh nhưng vẫn giữ nguyên tầm nhìn cốt lõi và tận dụng bài học đã tích lũy.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Xoay trục quá vội vàng chỉ sau vài tuần vì cảm tính hoặc thiếu kiên nhẫn thực thi bán hàng.
- [!] Ngược lại, cố chấp (Persevere) đổ thêm tiền quảng cáo vào một mô hình có LTV < CAC với hy vọng 'lớn lên sẽ có lãi'.
- [!] Xoay trục nửa vời: vừa làm mô hình mới vừa ôm khư khư mô hình cũ khiến nguồn lực bị xé lẻ.

### Checklist đầu ra bắt buộc
- [ ] Bảng chẩn đoán Business Model Canvas (Trước và Sau khi điều chỉnh).
- [ ] Báo cáo phân tích Unit Economics (LTV, CAC, Biên gộp, Churn) theo phân khúc.
- [ ] Kế hoạch thử nghiệm giả thuyết Pivot 30-45 ngày kèm ngưỡng đo lường thành công.
- [ ] Thông báo định hướng và tái phân bổ ngân sách cho đội ngũ điều hành.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-business-model-canvas-pivot.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-business-model-canvas-pivot` (Windows) hoặc `~/.gemini/config/plugins/ceo-business-model-canvas-pivot` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-business-model-canvas-pivot/` vào `.agents/skills/ceo-business-model-canvas-pivot` hoặc `.claude/skills/ceo-business-model-canvas-pivot`.

### Cấu trúc tệp trong Repository
```text
ceo-business-model-canvas-pivot/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-business-model-canvas-pivot/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
