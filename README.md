# 终端掼蛋 (Terminal Guandan)

跨平台（**Windows / macOS / Linux**）免依赖全屏终端**掼蛋**（4人结对、两副牌 108 张），支持完整竞技规则（级牌升级、`♥级牌` 逢人配百搭、同花顺、四到十炸、天王炸、进贡/还贡/双大王抗贡、接风、过A）与 **2~4 人局域网/联机开黑**。

<p align="center">
  <img src="assets/demo.gif" alt="终端掼蛋实机演示（逢人配 / 同花顺反压四炸 / 老板键 / 经典绿桌 / 4人联机大厅）" width="880" />
</p>

| 摸鱼暗黑主题（默认） | 经典棋牌室绿桌 (`--theme classic`) | 一键老板键 (`B` / `Tab`) |
| :---: | :---: | :---: |
| ![摸鱼暗黑主题](assets/stealth.png) | ![经典绿桌主题](assets/classic.png) | ![老板键伪装界面](assets/boss.png) |

- **开箱即用**：原生编译独立可执行文件，**无需安装 Python 或任何运行环境**，自带跨平台音效。
- **跨网在线 & 局域网结对开黑**：支持 **公网 6 位房间码联机**（`gd --online`，通过 `tui-game.me` 跨网直连，支持随机匹配与房间列表）以及 **局域网自动发现**（`--lan`），2~4 人组局，大厅按 `X` 自由换座选队友，空位自动补 AI，断线自动托管。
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

### 1. 公网在线开黑（跨网直连 `tui-game.me`，无需公网 IP）

任意网络的 2~4 位好友都可以直接跨网结对掼蛋（大厅按 `X` 自由换座选队友，未满 4 人房主按 `Enter` 自动补 AI 开局）：

```bash
# 1. 创建公网房间（自动生成 6 位房间码，例如 482913，发给好友即可）
gd --online --name 张三
# 也可以指定起始级牌（如直接打 10 或打 A）：
gd --online --level 10 --name 张三

# 2. 好友输入 6 位房间码直接加入
gd --online 482913 --name 李四

# 3. 快速匹配（自动加入公开空位房间，没有则自动建房等待）
gd --online quick --name 王五

# 4. 查看当前所有等待中的公开房间列表
gd --online list
```

> 默认连接官方联机服 `wss://tui-game.me/ws/gd`；也支持 `--server wss://你的域名/ws/gd` 或环境变量 `GD_SERVER` 连接自建多房间大厅（`gd --hub`）。

### 2. 局域网 / 自建服务器开黑（2~4 人组局，缺位补 AI）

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

3. **指定 IP 加入（局域网 / Tailscale / ZeroTier / 独立服均适用）**：
   ```bash
   gd --join 192.168.1.100 --name 李四
   # 指定非默认端口：
   gd --join 192.168.1.100:19892 --name 王五
   ```

4. **自建单房间 / 多房间大厅服务器**：
   ```bash
   gd --server-only --port 19892   # 单房间 TCP 服
   gd --hub --port 19892           # 多房间 WebSocket 大厅服（支持 6 位房间码与 /api/stats）
   ```

> **端口提示**：局域网联机使用 `TCP 19892`（可用 `--port` 自定义），自动发现使用 `UDP 19893`；公网 `--online` 走标准 `443 (WSS)` 端口，无需额外开防火墙端口。

### 3. 单机打 AI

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

---

## 许可证

- **预编译软件与演示资源**：免费闭源许可（Copyright © 2026 tui-game），允许个人免费非商业使用，禁止商用、二次分发或逆向反编译。
- **安装脚本（`install.sh` / `install.ps1`）**：遵循 MIT License。

完整条款请参阅 [LICENSE](LICENSE)。
