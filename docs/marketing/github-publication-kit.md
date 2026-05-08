# Ghostty MacGuard GitHub Publication Kit

This file contains ready-to-use copy for publishing Ghostty MacGuard on GitHub.

## Project Identity

- Public project name: `Ghostty MacGuard`
- Suggested repository name: `ghostty-macguard`
- Relationship: unofficial macOS-focused fork of Ghostty
- Upstream source: `https://github.com/ghostty-org/ghostty`
- Upstream baseline branch: `main`
- Upstream baseline commit: `063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`
- Source declaration: `docs/ORIGIN.md`
- Current verified app bundle: `Ghostty.app`
- Current verified bundle ID: `com.mitchellh.ghostty`

## Repository Description

English:

> Ghostty MacGuard: unofficial macOS Ghostty fork with ReleaseLocal universal app, Kitty graphics and terminal hardening, bilingual docs, and verified downloads.

中文：

> Ghostty MacGuard：非官方 macOS Ghostty 强化 fork，提供 ReleaseLocal 通用应用、Kitty graphics 与终端核心加固、中英文文档和已校验下载包。

## Suggested Topics

```text
ghostty-macguard
ghostty-fork
terminal-emulator
macos-terminal
terminal-app
terminal-graphics
macos
swiftui
swift-terminal
zig
zig-terminal
metal
kitty-graphics
apple-silicon
terminal
developer-tools
releasefast
release-local
ghostty
cli
```

## SEO Keywords

English:

- Ghostty MacGuard
- Ghostty MacGuard macOS
- unofficial Ghostty fork
- Ghostty macOS terminal
- Ghostty ReleaseLocal build
- native macOS terminal emulator
- Zig terminal emulator
- SwiftUI terminal app
- Metal terminal renderer
- Kitty graphics terminal
- Apple Silicon terminal emulator

中文：

- Ghostty MacGuard
- Ghostty MacGuard macOS
- Ghostty 非官方 fork
- Ghostty macOS 终端
- Ghostty 强化版
- macOS 原生终端模拟器
- Zig 终端模拟器
- SwiftUI 终端应用
- Metal 渲染终端
- Kitty graphics 终端
- Apple Silicon 终端工具

## GitHub Release Title

```text
Ghostty MacGuard 2026-05-09 (ReleaseLocal Universal)
```

## GitHub Release Body

```markdown
# Ghostty MacGuard 2026-05-09

Ghostty MacGuard is an independently named, unofficial macOS-focused hardening build of Ghostty for long-term local use.

Download:

- Release page: `https://github.com/sgInnora/ghostty-macguard/releases/tag/macguard-2026.05.09`
- App archive: `Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.zip`
- SHA256 file: `Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.sha256`

Source declaration:

- Upstream: `https://github.com/ghostty-org/ghostty`
- Branch baseline: `main`
- Commit baseline: `063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`
- Relationship: unofficial fork, not an official Ghostty release

## Highlights

- ReleaseLocal universal app: `x86_64 arm64`
- ReleaseFast `GhosttyKit.xcframework`
- Stronger Quick Terminal, split-pane, window-restore, and multi-display behavior
- Safer Kitty graphics image sizing, source clipping, shared-memory offsets, and placement math
- Hardened terminal-core boundary calculations for cursor movement, PageList, Screen, Selection, search, and stream parsing
- Safer Swift/C/Zig bridge handling for UTF-8 strings, config values, colors, mouse input, scroll deltas, and C API counts
- Bilingual documentation: Chinese and English release notes

## Validation

- `zig build test`: passed
- `zig build -Doptimize=ReleaseFast -Demit-macos-app=false`: passed
- `xcodebuild -configuration ReleaseLocal build`: passed
- `codesign --verify --deep --strict`: passed
- Architectures: `x86_64 arm64`

## Notes

This build is locally ad-hoc signed with hardened runtime. It is suitable for local long-term use. For broad public binary distribution, Apple Developer ID signing and notarization are recommended.

The current verified app bundle remains `Ghostty.app` with bundle ID `com.mitchellh.ghostty`; the public project and release identity is `Ghostty MacGuard`.

## Documentation

- Source declaration: `docs/ORIGIN.md`
- Chinese README: `README.zh-CN.md`
- Chinese release notes: `docs/releases/macos-hardening-2026-05.zh-CN.md`
- English release notes: `docs/releases/macos-hardening-2026-05.en.md`
```

## 中文发布正文

```markdown
# Ghostty MacGuard 2026-05-09

Ghostty MacGuard 是我们单独命名的非官方 macOS Ghostty 强化构建，面向长期本地使用。

下载：

- Release 页面：`https://github.com/sgInnora/ghostty-macguard/releases/tag/macguard-2026.05.09`
- 应用压缩包：`Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.zip`
- SHA256 文件：`Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.sha256`

来源声明：

- 上游：`https://github.com/ghostty-org/ghostty`
- 基线分支：`main`
- 基线 commit：`063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`
- 关系：非官方 fork，不是 Ghostty 官方发布版

## 亮点

- ReleaseLocal 通用应用：`x86_64 arm64`
- ReleaseFast `GhosttyKit.xcframework`
- Quick Terminal、分屏、窗口恢复、多显示器行为更稳
- Kitty graphics 图片大小、source clipping、共享内存 offset、placement math 更安全
- 终端核心的光标、PageList、Screen、Selection、搜索、stream 解析边界更稳
- Swift/C/Zig 桥接中的 UTF-8 字符串、配置值、颜色、鼠标输入、滚动值、C API count 转换更安全
- 提供中英文 README 和发布说明

## 验证

- `zig build test`：通过
- `zig build -Doptimize=ReleaseFast -Demit-macos-app=false`：通过
- `xcodebuild -configuration ReleaseLocal build`：通过
- `codesign --verify --deep --strict`：通过
- 架构：`x86_64 arm64`

## 说明

当前构建使用本地 ad-hoc 签名并开启 hardened runtime，适合本机长期使用。若面向大规模公开二进制分发，建议增加 Apple Developer ID 签名和 notarization。

当前已验证应用仍为 `Ghostty.app`，bundle ID 仍为 `com.mitchellh.ghostty`；公开项目与 release 名称为 `Ghostty MacGuard`。
```

## Social Copy

English:

> Published Ghostty MacGuard, an unofficial macOS-focused Ghostty hardening fork: ReleaseLocal universal app, safer Kitty graphics, stronger terminal-core boundary checks, improved Swift/C/Zig bridge robustness, and bilingual release notes.

中文：

> 发布 Ghostty MacGuard：一个非官方 macOS Ghostty 强化 fork，包含 ReleaseLocal 通用二进制、Kitty graphics 加固、终端核心边界修复、Swift/C/Zig 桥接改进与中英文说明。

## Recommended Release Asset Names

```text
Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.zip
Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.sha256
```

## Local Packaging Commands

```sh
mkdir -p dist
ditto -c -k --sequesterRsrc --keepParent \
  macos/build/ReleaseLocal/Ghostty.app \
  dist/Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.zip
shasum -a 256 dist/Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.zip \
  > dist/Ghostty-MacGuard-macOS-ReleaseLocal-universal-20260509.sha256
```

## Publication Checklist

- [ ] Confirm the target GitHub repository. Current `origin` points to `https://github.com/ghostty-org/ghostty.git`.
- [ ] Do not push directly to upstream `ghostty-org/ghostty` unless that is explicitly intended and authorized.
- [ ] Create an owned public repository, recommended name: `ghostty-macguard`.
- [ ] Add a separate remote, for example `git remote add macguard git@github.com:<your-account>/ghostty-macguard.git`.
- [ ] Commit code and documentation on a release branch.
- [ ] Push the branch only after explicit confirmation.
- [ ] Use a clear release tag, for example `macguard-2026.05.09`.
- [ ] Create a GitHub Release only after confirming binary distribution policy and signing/notarization expectations.
- [ ] Set repository description and topics using the copy above.
