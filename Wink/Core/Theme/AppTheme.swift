//
//  AppTheme.swift
//  Wink
//
//  Created by Yokogawa on 04/03/26.
//

import Foundation
import SwiftUI
import UIKit

public enum Theme {
    
    public enum Colors {
        
        // Primary action color — buttons, links, active states
        public static let accent = Color("AccentPrimary")
        public static let accentSoft = Color("AccentSoft")
        public static let accentDeep = Color("AccentDeep")
        
        // BACKGROUNDS — follows Apple layered background system
        public static let bgPrimary = Color("BgPrimary")
        public static let bgSecondary = Color("BgSecondary")
        public static let bgTertiary = Color("BgTertiary")
        public static let bgElevated = Color("BgElevated")

        // SURFACES
        public static let surfaceCard = Color("SurfaceCard")
        public static let surfaceInput = Color("SurfaceInput")

        // MESSAGE BUBBLES
        public static let bubbleOutgoing = Color("BubbleOutgoing")
        public static let bubbleIncoming = Color("BubbleIncoming")
        public static let bubbleOutgoingText = Color.white
        public static let bubbleIncomingText = Color("LabelPrimary")

        // LABELS — Apple's semantic label system
        public static let labelPrimary = Color("LabelPrimary")
        public static let labelSecondary = Color("LabelSecondary")
        public static let labelTertiary = Color("LabelTertiary")
        public static let labelQuaternary = Color("LabelQuaternary")
        
        // SEPARATORS
        public static let separator = Color("Separator")
        public static let separatorOpaque = Color("SeparatorOpaque")

        // STATUS
        public static let online = Color("StatusOnline")
        public static let away = Color("StatusAway")
        public static let offline = Color("StatusOffline")
        
        // SEMANTIC SYSTEM COLORS (maps to Apple's dynamic colors)
        public static let systemRed = Color(.systemRed)
        public static let systemGreen = Color(.systemGreen)
        public static let systemBlue = Color(.systemBlue)
        public static let systemOrange = Color(.systemOrange)
        public static let systemGray = Color(.systemGray)
        public static let systemGray2 = Color(.systemGray2)
        public static let systemGray3 = Color(.systemGray3)
        public static let systemGray4 = Color(.systemGray4)
        public static let systemGray5 = Color(.systemGray5)
        public static let systemGray6 = Color(.systemGray6)
        
        // AVATAR PALETTE — for generated contact avatars
        public static let avatarPalette: [Color] = [
            Color("#6C63FF"), // violet
            Color("#FF6584"), // rose
            Color("#43C6AC"), // teal
            Color("#F7971E"), // amber
            Color("#EE0979"), // pink
            Color("#4FACFE"), // sky
            Color("#A18CD1"), // lavender
            Color("#FBC2EB"), // blush
        ]
    }
    
    public enum Typography {
        
        @available(iOS 16, *)
        private static var lang: String {
            Locale.current.language.languageCode?.identifier ?? "en"
        }
        
        private static func adaptive(
                size: CGFloat,
                weight: Font.Weight = .regular,
                design: Font.Design = .default,
                koSize: CGFloat? = nil,
                jaSize: CGFloat? = nil
            ) -> Font {
                if #available(iOS 16, *) {
                    switch lang {
                    case "ko": return .system(size: koSize ?? (size - 2), weight: weight, design: .default)
                    case "ja": return .system(size: jaSize ?? (size - 3), weight: weight, design: .default)
                    default:   return .system(size: size,                 weight: weight, design: design)
                    }
                } else {
                    return .system(size: size, weight: weight, design: design)
                }
            }
        
        // DISPLAY (non-Dynamic Type — decorative headers)
        public static let displayLarge = Font.system(size: 34, weight: .bold,   design: .rounded)
        public static let displayMedium = Font.system(size: 28, weight: .bold,   design: .rounded)

        // NAVIGATION
        public static let navTitle = Font.system(size: 17, weight: .semibold, design: .default) // iOS nav bar standard
        public static let navLarge = Font.system(size: 34, weight: .bold,     design: .default) // Large nav title

        // BODY — Dynamic Type preferred in production
        public static let bodyLarge = Font.body                    // 17pt regular
        public static let bodyMedium = Font.callout                 // 16pt regular
        public static let bodySmall = Font.subheadline             // 15pt regular

        // LABELS
        public static let labelLarge = Font.headline                // 17pt semibold
        public static let labelMedium = Font.subheadline             // 15pt semibold
        public static let labelSmall = Font.footnote                // 13pt regular
        public static let labelXSmall = Font.caption                 // 12pt regular
        public static let labelXXSmall = Font.caption2               // 11pt regular

        // MESSAGES
        public static let messageBubble = Font.system(size: 16, weight: .regular, design: .default)
        public static let messageTime = Font.system(size: 11, weight: .regular, design: .default)
        public static let messageReaction = Font.system(size: 13, weight: .medium, design: .default)

        // CONTACT LIST
        public static let contactName = Font.system(size: 16, weight: .semibold, design: .default)
        public static let contactPreview = Font.system(size: 14, weight: .regular, design: .default)
        public static let contactTime = Font.system(size: 12, weight: .regular, design: .default)

        // BUTTONS
        public static let buttonLarge = Font.system(size: 17, weight: .semibold, design: .default)
        public static let buttonMedium = Font.system(size: 15, weight: .semibold, design: .default)
        public static let buttonSmall = Font.system(size: 13, weight: .semibold, design: .default)
        

    }

    public enum Spacing {
        public static let xxs: CGFloat = 2
        public static let xs: CGFloat = 4
        public static let sm: CGFloat = 8
        public static let md: CGFloat = 12
        public static let base: CGFloat = 16
        public static let lg: CGFloat = 20
        public static let xl: CGFloat = 24
        public static let xxl: CGFloat = 32
        public static let xxxl: CGFloat = 40
        public static let section: CGFloat = 44
        
        public static let screenHPadding: CGFloat = 16
        public static let cardPadding: CGFloat = 16
        public static let listRowPadding: CGFloat = 12
        public static let navBarHeight: CGFloat = 44
        public static let tabBarHeight: CGFloat = 83
    }
    
    public enum Radius {
        public static let xs: CGFloat = 4
        public static let sm: CGFloat = 8
        public static let md: CGFloat = 12
        public static let lg: CGFloat = 16
        public static let xl: CGFloat = 20
        public static let xxl: CGFloat = 24
        public static let pill: CGFloat = 999

        // Component-specific
        public static let card: CGFloat = 16
        public static let sheet: CGFloat = 20
        public static let inputField: CGFloat = 22
        public static let bubbleOutgoing: CGFloat = 18
        public static let bubbleIncoming: CGFloat = 18
        public static let avatar: CGFloat = 999
        public static let chip: CGFloat = 999
        public static let button: CGFloat = 14
        public static let buttonLarge: CGFloat = 16
    }
    
    public enum Shadow {
        
        public struct ShadowToken {
            let color: Color
            let radius: CGFloat
            let x: CGFloat
            let y: CGFloat
        }
        
        public static let none = ShadowToken(color: .clear, radius: 0, x: 0, y: 0)

        public static let xs = ShadowToken(color: Color.black.opacity(0.04), radius: 2, x: 0, y: 1)

        public static let sm = ShadowToken(color: Color.black.opacity(0.06), radius: 4, x: 0, y: 2)

        public static let md = ShadowToken(color: Color.black.opacity(0.08), radius: 12, x: 0, y: 4)

        public static let lg = ShadowToken(color: Color.black.opacity(0.12), radius: 24, x: 0, y: 8)

        public static let accent = ShadowToken(color: Color("#6C63FF").opacity(0.30), radius: 12, x: 0, y: 4)
    }
    
    public enum Animation {
        
        // Standard spring — interactive elements
        public static let spring = SwiftUI.Animation.spring(response: 0.35, dampingFraction: 0.75)
        // Quick — toggles, chips
        public static let quick  = SwiftUI.Animation.easeOut(duration: 0.18)
        // Smooth — page transitions
        public static let smooth = SwiftUI.Animation.easeInOut(duration: 0.28)
        // Bounce — message send
        public static let bounce = SwiftUI.Animation.spring(response: 0.4, dampingFraction: 0.6)
        // Gentle — background fades
        public static let gentle = SwiftUI.Animation.easeInOut(duration: 0.4)
    }
    
    public enum IconSize {
        public static let xs: CGFloat = 12
        public static let sm: CGFloat = 16
        public static let md: CGFloat = 20
        public static let lg: CGFloat = 24
        public static let xl: CGFloat = 28
        public static let tabBar: CGFloat = 24
        public static let navBar: CGFloat = 22
        public static let avatar: CGFloat = 40
        public static let avatarLg: CGFloat = 56
    }
    
    public enum Haptics {
        public static func messageSent() {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
        public static func reactionAdded() {
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        }
        public static func error() {
            UINotificationFeedbackGenerator().notificationOccurred(.error)
        }
        public static func success() {
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        }
        public static func selection() {
            UISelectionFeedbackGenerator().selectionChanged()
        }
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: (a, r, g, b) = (255, (int >> 8)*17, (int >> 4 & 0xF)*17, (int & 0xF)*17)
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:(a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB, red: Double(r)/255, green: Double(g)/255, blue: Double(b)/255, opacity: Double(a)/255)
    }
}

extension View {
    func themeShadow(_ token: Theme.Shadow.ShadowToken) -> some View {
        self.shadow(color: token.color, radius: token.radius, x: token.x, y: token.y)
    }
}

