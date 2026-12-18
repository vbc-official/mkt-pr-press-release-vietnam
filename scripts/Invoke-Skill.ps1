<#
.SYNOPSIS
PowerShell runner for standalone skill repository mkt-pr-press-release-vietnam.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mkt-pr-press-release-vietnam'
)

$ErrorActionPreference = 'Stop'
$SkillId = '164'
$SkillSlug = 'mkt-pr-press-release-vietnam'
$RepoUrl = 'https://github.com/vbc-official/mkt-pr-press-release-vietnam.git'

$RequiredInputs = @(
    @{ Field = 'Sự kiện / Thông tin công bố'; Detail = 'Sự kiện gì, diễn ra khi nào, ở đâu, các bên tham gia và ý nghĩa đối với thị trường/người tiêu dùng.' },
    @{ Field = 'Loại tài liệu'; Detail = 'Thông cáo báo chí (gửi phóng viên tự biên tập) hay Bài PR đăng trọn gói (Advertorial).' },
    @{ Field = 'Phát ngôn lãnh đạo (Quotes)'; Detail = 'Họ tên, chức danh chính xác của người phát ngôn và thông điệp cốt lõi muốn nhấn mạnh.' },
    @{ Field = 'Tư liệu đính kèm (Boilerplate & Media Kit)'; Detail = 'Đoạn giới thiệu chuẩn về doanh nghiệp (About Us), số liệu xác thực, ảnh/video chất lượng cao.' }
)
$Checklist = @(
    'Bản Thông cáo báo chí hoặc Bài PR hoàn chỉnh đúng chuẩn báo chí Việt Nam.',
    '2-3 phương án Tiêu đề + Sa-pô phù hợp từng nhóm báo (Kinh tế, Công nghệ, Đời sống).',
    'Đoạn Boilerplate chuẩn hóa và Bộ chú thích ảnh (Photo Captions).',
    'Checklist rà soát tính khách quan, chức danh và tuân thủ Luật Báo chí / Luật Quảng cáo.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Viết Thông cáo báo chí và bài PR chuẩn truyền thông Việt Nam'
            Category = 'SEO, Nội dung, Social & Thương hiệu'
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
