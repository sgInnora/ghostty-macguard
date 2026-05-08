import Foundation
#if !DOCK_TILE_PLUGIN
import GhosttyKit
#endif

extension OSColor {
    var isLightColor: Bool {
        return self.luminance > 0.5
    }

    var luminance: Double {
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0

        // getRed:green:blue:alpha requires sRGB space
        #if canImport(AppKit)
        guard let rgb = self.usingColorSpace(.sRGB) else { return 0 }
        #else
        let rgb = self
        #endif
        rgb.getRed(&r, green: &g, blue: &b, alpha: &a)
        return (0.299 * r) + (0.587 * g) + (0.114 * b)
    }

    var hexString: String? {
#if canImport(AppKit)
        guard let rgb = usingColorSpace(.deviceRGB) else { return nil }
        guard let red = Self.hexByteComponent(rgb.redComponent),
              let green = Self.hexByteComponent(rgb.greenComponent),
              let blue = Self.hexByteComponent(rgb.blueComponent) else { return nil }
        return String(format: "#%02X%02X%02X", red, green, blue)
#elseif canImport(UIKit)
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        guard self.getRed(&red, green: &green, blue: &blue, alpha: &alpha) else {
            return nil
        }

        // Convert to 0–255 range
        guard let r = Self.hexByteComponent(red),
              let g = Self.hexByteComponent(green),
              let b = Self.hexByteComponent(blue) else { return nil }

        // Format to hexadecimal
        return String(format: "#%02X%02X%02X", r, g, b)
#endif
    }

    /// Create an OSColor from a hex string.
    convenience init?(hex: String) {
        var cleanedHex = hex.trimmingCharacters(in: .whitespacesAndNewlines)

        // Remove `#` if present
        if cleanedHex.hasPrefix("#") {
            cleanedHex.removeFirst()
        }

        guard cleanedHex.count == 6 || cleanedHex.count == 8 else { return nil }

        let scanner = Scanner(string: cleanedHex)
        var hexNumber: UInt64 = 0
        guard scanner.scanHexInt64(&hexNumber), scanner.isAtEnd else { return nil }

        let red, green, blue, alpha: CGFloat
        if cleanedHex.count == 8 {
            alpha = CGFloat((hexNumber & 0xFF000000) >> 24) / 255
            red   = CGFloat((hexNumber & 0x00FF0000) >> 16) / 255
            green = CGFloat((hexNumber & 0x0000FF00) >> 8) / 255
            blue  = CGFloat(hexNumber & 0x000000FF) / 255
        } else { // 6 characters
            alpha = 1.0
            red   = CGFloat((hexNumber & 0xFF0000) >> 16) / 255
            green = CGFloat((hexNumber & 0x00FF00) >> 8) / 255
            blue  = CGFloat(hexNumber & 0x0000FF) / 255
        }

        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }

    func darken(by amount: CGFloat) -> OSColor {
        var h: CGFloat = 0, s: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        guard amount.isFinite else { return self }
#if canImport(AppKit)
        guard let hsbColor = self.usingColorSpace(.sRGB) else { return self }
        hsbColor.getHue(&h, saturation: &s, brightness: &b, alpha: &a)
#elseif canImport(UIKit)
        guard self.getHue(&h, saturation: &s, brightness: &b, alpha: &a) else { return self }
#endif
        guard h.isFinite, s.isFinite, b.isFinite, a.isFinite else { return self }
        return OSColor(
            hue: h,
            saturation: s,
            brightness: min(max(b * (1 - amount), 0), 1),
            alpha: a
        )
    }

    private static func hexByteComponent(_ component: CGFloat) -> Int? {
        guard component.isFinite else { return nil }
        return Int(min(max(component, 0), 1) * 255)
    }
}

// MARK: Ghostty Types
#if !DOCK_TILE_PLUGIN
extension OSColor {
    /// Create a color from a Ghostty color.
    convenience init(ghostty: ghostty_config_color_s) {
        let red = Double(ghostty.r) / 255
        let green = Double(ghostty.g) / 255
        let blue = Double(ghostty.b) / 255
        self.init(red: red, green: green, blue: blue, alpha: 1)
    }
}
#endif
