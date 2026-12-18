<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-business-model-canvas-pivot.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-business-model-canvas-pivot'
)

$ErrorActionPreference = 'Stop'
$SkillId = '485'
$SkillSlug = 'ceo-business-model-canvas-pivot'
$RepoUrl = 'https://github.com/vbc-official/ceo-business-model-canvas-pivot.git'

$RequiredInputs = @(
    @{ Field = 'Bức tranh BMC hiện tại'; Detail = 'Mô tả 9 khối hiện hành: Phân khúc KH, Giá trị cốt lõi, Kênh, Quan hệ KH, Dòng doanh thu, Nguồn lực, Hoạt động, Đối tác, Cấu trúc chi phí.' },
    @{ Field = 'Chỉ số Unit Economics 6 tháng gần nhất'; Detail = 'CAC, LTV, tỷ lệ chuyển đổi (Conversion Rate), biên lợi nhuận gộp và tỷ lệ rời bỏ (Churn Rate).' },
    @{ Field = 'Phản hồi định tính từ khách hàng'; Detail = 'Lý do khách hàng từ chối mua hoặc ngừng gia hạn dịch vụ sau lần đầu.' },
    @{ Field = 'Runway tiền mặt còn lại'; Detail = 'Số tháng công ty còn đủ tiền để thử nghiệm mô hình mới trước khi cạn vốn.' }
)
$Checklist = @(
    'Bảng chẩn đoán Business Model Canvas (Trước và Sau khi điều chỉnh).',
    'Báo cáo phân tích Unit Economics (LTV, CAC, Biên gộp, Churn) theo phân khúc.',
    'Kế hoạch thử nghiệm giả thuyết Pivot 30-45 ngày kèm ngưỡng đo lường thành công.',
    'Thông báo định hướng và tái phân bổ ngân sách cho đội ngũ điều hành.'
)

$WorkflowSteps = @(
    @{ Step = 'Ánh xạ và chẩn đoán 9 khối Business Model Canvas'; Actions = @('Điền trung thực thực trạng 9 khối BMC hiện tại (dựa trên dữ liệu thực tế, không dựa trên giả định mơ ước).', 'Đánh dấu các khối đang bị đứt gãy hoặc mất cân đối (ví dụ: Giá trị cốt lõi không giải quyết nỗi đau đủ lớn, hoặc Cấu trúc chi phí phình to so với Dòng doanh thu).') },
    @{ Step = 'Kiểm tra sức khỏe Unit Economics và Product-Market Fit'; Actions = @('Tính toán tỷ lệ LTV / CAC, thời gian hoàn vốn CAC (CAC Payback Period) và biên lợi nhuận gộp theo từng phân khúc khách hàng.', 'Xác định xem vấn đề nằm ở Kênh phân phối/Vận hành (có thể tối ưu) hay nằm ở Giá trị cốt lõi/Phân khúc khách hàng (cần xoay trục).') },
    @{ Step = 'Lựa chọn loại hình Pivot phù hợp (nếu quyết định xoay trục)'; Actions = @('Đánh giá các phương án Pivot phổ biến: Customer Segment Pivot (đổi tệp khách hàng, ví dụ B2C sang B2B), Value Capture Pivot (đổi mô hình thu tiền từ bán đứt sang thuê bao), Zoom-in Pivot (tách 1 tính năng được yêu thích nhất thành sản phẩm chính), Channel Pivot (đổi kênh phân phối).', 'Chọn 01 phương án Pivot khả thi nhất phù hợp với nguồn lực lõi và Runway còn lại.') },
    @{ Step = 'Thiết kế thử nghiệm kiểm chứng giả thuyết mới trong 30-45 ngày'; Actions = @('Đặt ra 2-3 giả thuyết rủi ro nhất của mô hình mới và thiết kế thử nghiệm chi phí thấp (Smoke Test, Pre-order, Pilot có trả phí).', 'Quy định trước ngưỡng thành công (Success Criteria) rõ ràng bằng con số để tránh tự lừa dối bản thân.') },
    @{ Step = 'Ra quyết định chính thức và tái phân bổ nguồn lực'; Actions = @('Nếu thử nghiệm đạt ngưỡng: thông báo chính thức với đội ngũ và cổ đông, cắt bỏ mảng cũ kém hiệu quả và dồn toàn lực sang mô hình mới.', 'Nếu không đạt: dừng thử nghiệm nhanh, bảo toàn tiền mặt hoặc thử phương án Pivot dự phòng tiếp theo.') }
)
$Rules = @(
    'Tỷ lệ vàng Unit Economics bền vững: LTV / CAC >= 3.0 và thời gian hoàn vốn CAC (CAC Payback) <= 12 tháng.',
    'Quy tắc Runway tối thiểu khi Pivot: Chỉ thực hiện Pivot lớn khi Runway còn >= 4-6 tháng để đủ thời gian kiểm chứng và gọi vốn/tạo dòng tiền.',
    'Định nghĩa Pivot chuẩn: Thay đổi chiến lược hoặc cấu trúc mô hình kinh doanh nhưng vẫn giữ nguyên tầm nhìn cốt lõi và tận dụng bài học đã tích lũy.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Rà soát Business Model Canvas và quyết định xoay trục mô hình kinh doanh'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
