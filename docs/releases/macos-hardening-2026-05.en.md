# Ghostty MacGuard macOS Hardening Release Notes

Date: 2026-05-09

Project name: Ghostty MacGuard

Source: official `ghostty-org/ghostty` `main` branch, baseline commit `063ac3ecc5adae6360ae2044dc54e7a68c64f3a1`

Relationship: unofficial fork, retaining upstream license, copyright, and attribution

Build type: ReleaseLocal macOS universal app

Artifact: `macos/build/ReleaseLocal/Ghostty.app`

Installed path: `/Applications/Ghostty.app`

## Summary

Ghostty MacGuard is an independently named, unofficial macOS-focused hardening build of Ghostty. It improves long-term stability around window geometry, multi-display behavior, split panes, Quick Terminal, Kitty graphics, search, rendering, configuration parsing, and Swift/C/Zig bridge boundaries.

## User-Facing Improvements

### Native macOS Experience

- Quick Terminal positioning is more reliable across centered, bottom, and multi-display layouts.
- Quick Terminal animations now use the target frame instead of stale window dimensions.
- Per-screen Quick Terminal frame cache rejects invalid saved geometry.
- Split dragging rejects NaN, infinity, zero-size, and out-of-range ratio updates.
- Split divider accessibility percentages normalize ratios before conversion.
- Command Palette selection uses a shared safe index helper after filtering.
- Terminal default window frames and content resize increments reject invalid geometry.
- Custom App Icon code handles missing resources, invalid colors, and persistence failures more safely.
- Update UI progress handles unknown length, zero expected length, overflow, NaN, and infinity.
- AppleScript mouse position, scroll, and surface configuration inputs reject invalid values.

### Terminal Core

- Cursor movement, insertion, deletion, erasing, and scroll-region boundaries use widened or saturating calculations.
- PageList row/column boundaries, page iteration, preserved cursor, wrap movement, and row erasure are more defensive.
- Screen, Selection, and Terminal previous/next cell calculations reduce underflow and overflow risk.
- Search paths handle empty needles, history-only results, and sliding-window highlight ranges more safely.
- Stream ground state ignores non-printing C0/DEL and UTF-8 encoded C1 control characters.
- OSC 5522 Kitty clipboard option names require a boundary, preventing prefix-key misparsing such as `id2` as `id`.

### Kitty Graphics and Image Handling

- Kitty image chunk accumulation uses remaining-capacity checks.
- Image byte length, shared-memory offsets, source rectangles, and placement pixel math are guarded.
- Unicode placement source clipping uses remaining-span comparisons.
- C API Kitty graphics placement visibility avoids signed row addition.

### Rendering and GPU Paths

- Metal layer pixel sizes and IOSurface callback dimensions are validated before conversion.
- Metal/OpenGL buffer capacity and byte-size calculations use checked conversions.
- Metal 128-bit texture formats now map to 16 bytes per pixel.
- OpenGL texture and viewport geometry reject values that cannot be represented.
- Renderer padding, projection, alpha, image copy, and cell-buffer capacity calculations are more defensive.

### Swift/C/Zig Bridge Safety

- C strings, UTF-8 buffers, env vars, key tables, URLs, and config strings use safer helper paths.
- Color, font size, mouse coordinate, scroll delta, progress, and palette index conversions are range-checked.
- C API output lengths, search counts, and image storage limits use saturating or exact conversions.

## Build and Validation

The following gates passed:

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

Results:

- `zig build test`: passed.
- `ReleaseFast` `GhosttyKit.xcframework`: passed.
- `ReleaseLocal` macOS app build: passed.
- Code signing verification: passed.
- Architectures: `x86_64 arm64`.
- Bundle ID: `com.mitchellh.ghostty`.

## Notes

- This is an unofficial fork, not an official Ghostty release.
- Full source declaration: `docs/ORIGIN.md`.
- Xcode still prints a CoreSimulator version warning, but the selected macOS destination builds successfully.
- This app is locally ad-hoc signed with hardened runtime and is suitable for local long-term use.
- For broad public binary distribution, add Apple Developer ID signing and notarization.

## Suggested GitHub Topics

`ghostty-macguard`, `ghostty-fork`, `terminal-emulator`, `macos`, `swiftui`, `zig`, `metal`, `kitty-graphics`, `apple-silicon`, `terminal`, `releasefast`, `developer-tools`
