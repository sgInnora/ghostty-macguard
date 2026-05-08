# Ghostty MacGuard（非官方 macOS 强化版）

> Ghostty MacGuard 是我们单独命名的非官方 macOS 强化 fork，用于公开仓库展示、长期使用安装和发布传播。英文原版项目介绍见 [README.md](README.md)。

Ghostty 是一个快速、原生、功能丰富的终端模拟器。Ghostty MacGuard 基于官方 `ghostty-org/ghostty` 的 `main` 分支，当前基线 commit 为 `063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`。这个构建重点面向 macOS 长期使用体验：减少异常输入、窗口几何、多屏、Kitty graphics、搜索、渲染和 Swift/C/Zig 边界转换中的崩溃风险。

## 快速下载

最新版 Release：

<https://github.com/sgInnora/ghostty-macguard/releases/tag/macguard-2026.05.09>

| 项目 | 值 |
| --- | --- |
| 发布版本 | `macguard-2026.05.09` |
| 应用包 | `Ghostty.app` |
| Bundle ID | `com.mitchellh.ghostty` |
| 架构 | `x86_64 arm64` |
| 下载文件 | `Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.zip` |
| SHA256 | `6d268c8fd638731beaa967b7b559f55625dd261c68a0ea1568f2a7f369fd2b1d` |
| 签名 | 本地 ad-hoc 签名，开启 hardened runtime |

从下载包安装：

```sh
ditto -x -k Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.zip /tmp/ghostty-macguard
ditto /tmp/ghostty-macguard/Ghostty.app /Applications/Ghostty.app
```

校验下载包和应用：

```sh
shasum -a 256 -c Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.sha256
codesign --verify --deep --strict --verbose=2 /Applications/Ghostty.app
lipo -archs /Applications/Ghostty.app/Contents/MacOS/ghostty
```

## 来源声明

- 项目名：`Ghostty MacGuard`
- 建议仓库名：`ghostty-macguard`
- 来源：官方上游 `https://github.com/ghostty-org/ghostty`
- 基线分支：`main`
- 基线 commit：`063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`
- 关系：非官方 fork，保留上游许可证、版权与署名，不代表 Ghostty 官方发布。
- 当前已验证应用仍为 `Ghostty.app`，bundle ID 仍为 `com.mitchellh.ghostty`；如需改成新的 App 名称和 bundle ID，应单独重建、签名并验证。

## 本次强化重点

- **macOS 原生体验更稳**：Quick Terminal 多屏定位、窗口恢复、分屏拖拽、Command Palette、更新进度、自定义 App Icon、AppleScript 参数校验都做了边界修复。
- **终端核心更稳**：光标移动、选择、搜索、滚动区域、PageList、Kitty graphics、OSC/CSI 解析等路径增加了溢出保护和异常输入处理。
- **渲染层更安全**：Metal/OpenGL buffer、texture、viewport、surface size、padding、projection、image copy 等计算增加了尺寸校验。
- **跨语言桥接更可靠**：Swift/C/Zig 之间的字符串、长度、颜色、鼠标、scroll、image storage limit 等转换改为精确或饱和处理。
- **ReleaseLocal 长期使用构建**：当前安装版使用 `ReleaseLocal` 配置，不是 Debug 构建；本地 ad-hoc 签名并开启 hardened runtime。

## 已验证产物

本机已生成并安装：

```text
/Applications/Ghostty.app
```

本地 ReleaseLocal 构建产物：

```text
macos/build/ReleaseLocal/Ghostty.app
```

验证结果：

- `zig build test` 通过。
- `zig build -Doptimize=ReleaseFast -Demit-macos-app=false` 通过。
- `xcodebuild -configuration ReleaseLocal ... build` 通过。
- `codesign --verify --deep --strict` 通过。
- 架构：`x86_64 arm64`。

## 安装

如果你从本仓库构建：

```sh
/opt/homebrew/opt/zig@0.15/bin/zig build -Doptimize=ReleaseFast -Demit-macos-app=false
env -i HOME="$HOME" PATH=/usr/bin:/bin:/usr/sbin:/sbin \
  xcodebuild -project macos/Ghostty.xcodeproj \
  -scheme Ghostty \
  -configuration ReleaseLocal \
  SYMROOT="$PWD/macos/build" \
  build
ditto "$PWD/macos/build/ReleaseLocal/Ghostty.app" /Applications/Ghostty.app
```

## 适合谁

- 希望在 macOS 上长期使用 Ghostty 的用户。
- 使用 Quick Terminal、多窗口、分屏、多显示器、Kitty graphics、AppleScript 或自定义图标的用户。
- 想关注 Ghostty SwiftUI/macOS 原生实现、Zig 终端核心和 Metal 渲染稳定性的开发者。

## 公开发布说明

完整双语发布说明：

- [Release 下载页](https://github.com/sgInnora/ghostty-macguard/releases/tag/macguard-2026.05.09)
- [来源声明](docs/ORIGIN.md)
- [中文发布说明](docs/releases/macos-hardening-2026-05.zh-CN.md)
- [English release notes](docs/releases/macos-hardening-2026-05.en.md)
- [GitHub 发布与 SEO 文案包](docs/marketing/github-publication-kit.md)

## 说明

这个构建使用本地签名，适合本机长期使用。面向大量外部分发时，建议进一步使用 Apple Developer ID 签名和 notarization。
