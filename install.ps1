# One-line installer for Terminal Guandan (https://github.com/tui-game/guandan)
# Downloads the prebuilt native Windows executable from GitHub Releases (no Python required).
#
# Usage:
#   irm https://raw.githubusercontent.com/tui-game/guandan/main/install.ps1 | iex
$ErrorActionPreference = "Stop"

$Repo = "tui-game/guandan"
$Asset = "gd-windows-x64.zip"
$Version = if ($env:GD_VERSION) { $env:GD_VERSION } else { "latest" }
$InstallDir = if ($env:GD_INSTALL_DIR) { $env:GD_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "gd" }

if ($Version -eq "latest") {
    $Url = "https://github.com/$Repo/releases/latest/download/$Asset"
} else {
    $Url = "https://github.com/$Repo/releases/download/$Version/$Asset"
}

if ($env:GD_MIRROR) {
    $Url = "$($env:GD_MIRROR.TrimEnd('/'))/$Url"
}

$TmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("gd_install_" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $TmpDir | Out-Null

try {
    $ZipPath = Join-Path $TmpDir $Asset
    Write-Host "==> 正在下载 $Asset..." -ForegroundColor Cyan
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $Url -OutFile $ZipPath -UseBasicParsing

    Expand-Archive -Path $ZipPath -DestinationPath $TmpDir -Force
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

    $TargetExe = Join-Path $InstallDir "gd.exe"
    Move-Item -Path (Join-Path $TmpDir "gd.exe") -Destination $TargetExe -Force

    $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $PathParts = @()
    if ($UserPath) {
        $PathParts = $UserPath -split ";" | Where-Object { $_ -ne "" }
    }
    if ($PathParts -notcontains $InstallDir) {
        $NewUserPath = ($PathParts + $InstallDir) -join ";"
        [Environment]::SetEnvironmentVariable("Path", $NewUserPath, "User")
    }
    if (($env:Path -split ";") -notcontains $InstallDir) {
        $env:Path = "$InstallDir;$env:Path"
    }

    Write-Host ""
    Write-Host "安装成功: $TargetExe" -ForegroundColor Green
    Write-Host "推荐使用 Windows Terminal 运行：" -ForegroundColor Cyan
    Write-Host "  gd                         # 单机打 AI（默认摸鱼暗黑主题）"
    Write-Host "  gd --host --name 你的昵称   # 房主开房（2~4 人联机，缺位自动补 AI）"
    Write-Host "  gd --lan  --name 你的昵称   # 自动加入同局域网房间"
} finally {
    Remove-Item -Path $TmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
