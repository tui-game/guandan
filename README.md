# 终端掼蛋 (Terminal Guandan)

跨平台（**Windows / macOS / Linux**）免依赖全屏终端**掼蛋**（4人结对、两副牌 108 张），支持完整竞技规则（级牌升级、`♥级牌` 逢人配百搭、同花顺、四到十炸、天王炸、进贡/还贡/双大王抗贡、接风、过A）与 **2~4 人局域网/联机开黑**。

<p align="center">
  <img src="assets/demo.gif" alt="终端掼蛋实机演示（逢人配 / 同花顺反压四炸 / 老板键 / 经典绿桌 / 4人联机大厅）" width="880" />
</p>

| 摸鱼暗黑主题（默认） | 经典棋牌室绿桌 (`--theme classic`) | 一键老板键 (`B` / `Tab`) |
| :---: | :---: | :---: |
| ![摸鱼暗黑主题](assets/stealth.png) | ![经典绿桌主题](assets/classic.png) | ![老板键伪装界面](assets/boss.png) |

- **开箱即用**：原生编译独立可执行文件，**无需安装 Python 或任何运行环境**，自带跨平台音效。
- **2~4 人联机开黑**：默认双人结对为队友，大厅按 `X` 可自由换座选队友/对手，空位自动补智能 AI，支持局域网自动发现（`--lan`）、断线 AI 托管及独立服务器模式（`--server-only`）。
- **摸鱼友好**：默认启用低调暗黑终端主题（透明融入终端底色，远看像 `lazygit` / `k9s`），内置一键**老板键**（联机等待他人出牌时也可秒切，切回自动同步最新牌局）。

---

## 快速安装

### 一键安装（推荐）

- **macOS / Linux**：
  ```bash
  curl -fsSL https://raw.githubusercontent.com/tui-game/guandan/main/install.sh | bash
  ```

- **Windows（PowerShell，推荐使用 Windows Terminal）**：
  ```powershell
  irm https://raw.githubusercontent.com/tui-game/guandan/main/install.ps1 | iex
  ```

### 手动下载

前往 [**Releases 页面**](https://github.com/tui-game/guandan/releases/latest) 下载对应系统的压缩包，解压后运行 `gd`（Windows 为 `gd.exe`）：

| 平台 | 文件名 | 说明 |
| --- | --- | --- |
| Windows (x64) | `gd-windows-x64.zip` | 推荐使用 Windows Terminal (`wt`) 运行 `gd.exe` |
| macOS (Apple Silicon M1/M2/M3/M4) | `gd-macos-arm64.tar.gz` | 手动解压如被系统拦截可执行 `xattr -d com.apple.quarantine ./gd` |
| macOS (Intel) | `gd-macos-x64.tar.gz` | 手动解压如被系统拦截可执行 `xattr -d com.apple.quarantine ./gd` |
| Linux (x64) | `gd-linux-x64.tar.gz` | 解压后直接运行 `./gd` |

---

## 怎么玩

### 1. 局域网 / 联机开黑（2~4 人组局，缺位补 AI）

1. **房主开房**：
   ```bash
   gd --host --name 张三
   # 也可以指定起始级牌（例如直接从打 10 或打 A 开始）：
   gd --host --level 10 --name 张三
   ```
   大厅展示 4 个座位（座位 1&3 为 A 队、座位 2&4 为 B 队），任意玩家可按 `X` 换座选队友；房主随时按 `Enter` 开局，未满座位自动由智能 AI 补位。

2. **同局域网好友自动发现加入**：
   ```bash
   gd --lan --name 李四
   ```

3. **指定 IP 加入（局域网 / Tailscale / ZeroTier / 公网服务器均适用）**：
   ```bash
   gd --join 192.168.1.100 --name 李四
   # 指定非默认端口：
   gd --join 192.168.1.100:19892 --name 王五
   ```

4. **独立服务器模式（挂在内网或云服务器上随时开黑）**：
   ```bash
   gd --server-only --port 19892
   ```

> **端口提示**：联机对战使用 `TCP 19892`（可用 `--port` 自定义），局域网自动发现使用 `UDP 19893`。

### 2. 单机打 AI

```bash
# 默认：低调摸鱼暗黑主题 + 全屏方向键选牌（从打 2 开始）
gd

# 经典棋牌室绿桌白牌主题
gd --theme classic

# 指定起始级牌（例如直接体验打 10 或打 A）
gd --level 10
gd --level A

# 打字出牌模式（如输入 33344 / 78910J / h5 / * / p）
gd --text

# 观战模式（四名 AI 自动对战一局）
gd --auto --speed 0.4
```

---

## 交互快捷键

| 按键 | 功能 |
| --- | --- |
| `←` / `→` 或 `A` / `D` | 左右移动选牌光标 |
| `Space` / `↑` / `↓` | 选中 / 取消选中当前牌（联机等待期间也支持提前预选） |
| `Enter` | 出牌 / 确认进还贡 / 要不起时直接过牌 / 房主开局 |
| `P` / `0` | 不出（过牌） |
| `H` | 智能提示（重复按可循环切换候选出牌，含逢人配与同花顺） |
| `C` / `Esc` | 清空当前选牌 |
| `G` | 一键理牌（点数大小排序 ↔ 炸弹与逢人配优先） |
| `M` | 显示 / 隐藏 2 副牌动态记牌器 |
| `X` | 换座组队（联机大厅内可用） |
| `B` / `Tab` | **老板键**（瞬间静音并切换为假集群监控/构建日志界面，按任意键秒回牌局） |
| `S` | 开启 / 静音音效（也可用 `--mute` 启动静音） |
| `V` | 实时切换配色（摸鱼暗黑 ↔ 经典绿桌） |
| `T` | 切换方向键选牌模式 / 打字输入模式（单机模式） |
| `Q` | 退出游戏 / 离开房间 |

---

## 常见问题

- **Windows 终端显示错位或无颜色？** 请使用 **Windows Terminal**（Win11 自带），推荐窗口尺寸不小于 100×28（27 张手牌完整展开更舒爽）。
- **macOS 提示“无法验证开发者”？** 使用上方一键安装脚本会自动处理；手动解压请执行 `xattr -d com.apple.quarantine ./gd`。
- **如何卸载？** macOS/Linux 删除 `~/.local/bin/gd`，Windows 删除 `%LOCALAPPDATA%\gd` 目录即可。
