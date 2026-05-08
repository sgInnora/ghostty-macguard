# Ghostty MacGuard macOS 强化版发布说明

发布日期：2026-05-09

项目名：Ghostty MacGuard

来源：官方 `ghostty-org/ghostty` `main` 分支，基线 commit `063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`

关系：非官方 fork，保留上游许可证、版权和署名

构建类型：ReleaseLocal macOS universal app

产物：`macos/build/ReleaseLocal/Ghostty.app`

安装路径：`/Applications/Ghostty.app`

## 一句话介绍

Ghostty MacGuard 是我们单独命名的非官方 Ghostty macOS 强化构建：重点提升窗口、多屏、分屏、Quick Terminal、Kitty graphics、搜索、渲染、配置解析和 Swift/C/Zig 桥接路径的稳定性。

## 主要功能与体验更新

### macOS 原生体验

- Quick Terminal 的居中、底部、多屏幕定位更可靠。
- Quick Terminal 的动画起点改为基于目标 frame，避免从错误位置弹出。
- Quick Terminal 的 per-screen frame 缓存会校验无效尺寸，避免恢复坏窗口位置。
- 分屏拖拽会拒绝 NaN、无限值、零尺寸和越界比例。
- 分屏 divider 的可访问性百分比先做比例归一化，读屏和键盘调整更一致。
- Command Palette 使用安全索引读取过滤结果，降低过滤后选中项错位或越界风险。
- Terminal 默认窗口 frame、内容尺寸和 step resize increment 会校验非有限值和非法尺寸。
- 自定义 App Icon 的资源、颜色、持久化失败路径不再依赖强制解包。
- Update UI 的下载、解压、安装进度对未知长度、零长度、溢出和非有限值更稳。
- AppleScript 鼠标位置、滚动和 surface 配置会拒绝不可表示的输入。

### 终端核心

- 光标移动、插入、删除、擦除、滚动区域边界改为更明确的 widened/saturating 计算。
- PageList 行列边界、分页迭代、保留 cursor、换行移动和行擦除增加边界保护。
- Screen/Selection/Terminal 的上一列、下一列、剩余列/行计算减少 underflow/overflow 风险。
- 搜索系统处理空 needle、历史结果、滑动窗口高亮范围时更安全。
- Stream ground state 会忽略不应打印的 C0/DEL 和 UTF-8 编码 C1 控制字符。
- OSC 5522 Kitty clipboard option 名称需要边界，不再把 `id2` 当成 `id`。

### Kitty graphics 和图片路径

- Kitty image chunk 累积使用剩余容量检查，避免 `len + data.len` 溢出。
- 图片 byte length、共享内存 offset、source rectangle、placement pixel math 增加检查。
- Unicode placement source clipping 使用 remaining-span 比较，避免 origin + span 溢出式判断。
- C API 的 Kitty graphics visibility 检查避免 signed row 加法。

### 渲染和 GPU 路径

- Metal layer pixel size 和 IOSurface 回调尺寸会先校验再转换。
- Metal/OpenGL buffer 容量和 byte size 计算增加 checked conversion。
- Metal texture 128-bit pixel format 修正为 16 bytes per pixel。
- OpenGL texture/viewport 尺寸转换会拒绝不能表示的值。
- Renderer padding、projection、alpha、image copy 和 cell buffer capacity 增加防护。

### Swift/C/Zig 边界

- C 字符串、UTF-8 buffer、env var、key table、URL、config string 读取集中通过安全 helper。
- 颜色、font size、mouse coordinate、scroll delta、progress、palette index 等跨语言参数增加范围校验。
- C API 输出长度、search count、image storage limit 等转换改为饱和或精确转换。

## 构建与验证

关键验证已经通过：

```sh
/opt/homebrew/opt/zig@0.15/bin/zig build test
/opt/homebrew/opt/zig@0.15/bin/zig build -Doptimize=ReleaseFast -Demit-macos-app=false
env -i HOME="$HOME" PATH=/usr/bin:/bin:/usr/sbin:/sbin \
  xcodebuild -project macos/Ghostty.xcodeproj \
  -scheme Ghostty \
  -configuration ReleaseLocal \
  SYMROOT=/Users/anwu/Documents/code/tools/ghostty/macos/build \
  build
codesign --verify --deep --strict --verbose=2 macos/build/ReleaseLocal/Ghostty.app
lipo -archs macos/build/ReleaseLocal/Ghostty.app/Contents/MacOS/ghostty
```

验证结果：

- `zig build test`：通过。
- `ReleaseFast` 底层 `GhosttyKit.xcframework`：通过。
- `ReleaseLocal` macOS app：通过。
- 签名校验：通过。
- 架构：`x86_64 arm64`。
- Bundle ID：`com.mitchellh.ghostty`。

## 已知说明

- 这是非官方 fork，不是 Ghostty 官方发布版。
- 完整来源声明见 `docs/ORIGIN.md`。
- Xcode 会打印 CoreSimulator 版本警告：本构建目标是 macOS `My Mac`，构建已通过。
- 当前应用为本地 ad-hoc 签名并开启 hardened runtime，适合本机长期使用。
- 面向公开二进制大规模分发时，建议额外完成 Apple Developer ID 签名和 notarization。

## 推荐 GitHub 标签

`ghostty-macguard`, `ghostty-fork`, `terminal-emulator`, `macos`, `swiftui`, `zig`, `metal`, `kitty-graphics`, `apple-silicon`, `terminal`, `releasefast`, `developer-tools`
