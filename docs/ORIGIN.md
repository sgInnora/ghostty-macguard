# Ghostty MacGuard Source Declaration

## English

Ghostty MacGuard is an independently named, unofficial macOS-focused fork and
ReleaseLocal build of Ghostty.

Upstream source:

- Official upstream: `https://github.com/ghostty-org/ghostty`
- Upstream branch baseline: `main`
- Upstream commit baseline: `063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`
- Upstream local decoration at preparation time: `tip`
- Local preparation date: 2026-05-09

Relationship to upstream:

- This project is not an official Ghostty release.
- The fork keeps upstream license, copyright, and attribution.
- The fork name is used to distinguish our GitHub distribution from the
  official upstream project.
- The currently verified app bundle remains `Ghostty.app` with bundle ID
  `com.mitchellh.ghostty`; app-level renaming should be done as a separate
  rebuild and validation pass.

Local focus:

- macOS `ReleaseLocal` universal build for long-term local use.
- Safer macOS window, Quick Terminal, split-pane, AppleScript, update UI, and
  app-icon behavior.
- Hardened terminal-core calculations around cursor movement, PageList,
  Screen, Selection, search, stream parsing, and Kitty graphics.
- Safer rendering, Metal/OpenGL, and Swift/C/Zig boundary conversions.

## 中文

Ghostty MacGuard 是我们单独命名的非官方 macOS 强化 fork 和 ReleaseLocal 构建。

上游来源：

- 官方上游：`https://github.com/ghostty-org/ghostty`
- 上游基线分支：`main`
- 上游基线 commit：`063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`
- 准备发布时的本地标记：`tip`
- 本地准备日期：2026-05-09

与上游关系：

- 这不是 Ghostty 官方发布版。
- 本 fork 保留上游许可证、版权和署名。
- 单独命名是为了区分我们在自己 GitHub 账户下发布的版本和官方主项目。
- 当前已验证应用仍为 `Ghostty.app`，bundle ID 仍为
  `com.mitchellh.ghostty`；如果要进一步修改应用名、bundle ID、图标和签名，
  应作为单独的重新构建与验证流程处理。

本地强化重点：

- 面向长期使用的 macOS `ReleaseLocal` universal 构建。
- macOS 窗口、Quick Terminal、分屏、AppleScript、更新 UI、自定义图标路径更稳。
- 终端核心的光标、PageList、Screen、Selection、搜索、stream 解析和 Kitty
  graphics 边界计算更稳。
- 渲染、Metal/OpenGL 以及 Swift/C/Zig 边界转换更安全。
