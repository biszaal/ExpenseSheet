//
//  AppTheme.swift
//  ExpenseSheet
//
//  Created by Claude Code
//  Copyright © 2025 ExpenseSheet. All rights reserved.
//

import SwiftUI

/// Centralized theme system for consistent design across the app
struct AppTheme {

    // MARK: - Colors
    struct Colors {
        // Primary Brand Colors
        static let primary = Color(red: 38/255, green: 100/255, blue: 115/255)
        static let primaryLight = Color(red: 58/255, green: 120/255, blue: 135/255)
        static let primaryDark = Color(red: 28/255, green: 80/255, blue: 95/255)

        // Accent Colors
        static let accent = Color.blue
        static let success = Color.green
        static let warning = Color.orange
        static let error = Color.red

        // Neutral Colors
        static let background = Color(UIColor.systemBackground)
        static let secondaryBackground = Color(UIColor.secondarySystemBackground)
        static let tertiaryBackground = Color(UIColor.tertiarySystemBackground)

        // Text Colors
        static let textPrimary = Color.primary
        static let textSecondary = Color.secondary
        static let textTertiary = Color(UIColor.tertiaryLabel)

        // UI Element Colors
        static let cardBackground = Color(UIColor.secondarySystemBackground)
        static let divider = Color(UIColor.separator)

        // Chart Colors
        static let chartColors: [Color] = [
            Color(red: 52/255, green: 168/255, blue: 83/255),   // Green
            Color(red: 234/255, green: 67/255, blue: 53/255),   // Red
            Color(red: 251/255, green: 188/255, blue: 5/255),   // Yellow
            Color(red: 66/255, green: 133/255, blue: 244/255),  // Blue
            Color(red: 156/255, green: 39/255, blue: 176/255),  // Purple
            Color(red: 255/255, green: 112/255, blue: 67/255),  // Orange
            Color(red: 38/255, green: 166/255, blue: 154/255),  // Teal
            Color(red: 121/255, green: 85/255, blue: 72/255)    // Brown
        ]
    }

    // MARK: - Typography
    struct Typography {
        // Font Sizes
        static let largeTitle: CGFloat = 34
        static let title1: CGFloat = 28
        static let title2: CGFloat = 22
        static let title3: CGFloat = 20
        static let headline: CGFloat = 17
        static let body: CGFloat = 17
        static let callout: CGFloat = 16
        static let subheadline: CGFloat = 15
        static let footnote: CGFloat = 13
        static let caption1: CGFloat = 12
        static let caption2: CGFloat = 11

        // Font Weights
        enum Weight {
            case regular
            case medium
            case semibold
            case bold

            var value: Font.Weight {
                switch self {
                case .regular: return .regular
                case .medium: return .medium
                case .semibold: return .semibold
                case .bold: return .bold
                }
            }
        }

        // Predefined Text Styles
        static func largeTitle(weight: Weight = .bold) -> Font {
            .system(size: largeTitle, weight: weight.value, design: .default)
        }

        static func title(weight: Weight = .bold) -> Font {
            .system(size: title1, weight: weight.value, design: .default)
        }

        static func headline(weight: Weight = .semibold) -> Font {
            .system(size: headline, weight: weight.value, design: .default)
        }

        static func body(weight: Weight = .regular) -> Font {
            .system(size: body, weight: weight.value, design: .default)
        }

        static func caption(weight: Weight = .regular) -> Font {
            .system(size: caption1, weight: weight.value, design: .default)
        }
    }

    // MARK: - Spacing
    struct Spacing {
        static let xxxs: CGFloat = 2
        static let xxs: CGFloat = 4
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 40
        static let xxxl: CGFloat = 48
    }

    // MARK: - Corner Radius
    struct CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let extraLarge: CGFloat = 20
    }

    // MARK: - Shadows
    struct Shadow {
        static let small = ShadowStyle(
            color: Color.black.opacity(0.1),
            radius: 4,
            x: 0,
            y: 2
        )

        static let medium = ShadowStyle(
            color: Color.black.opacity(0.15),
            radius: 8,
            x: 0,
            y: 4
        )

        static let large = ShadowStyle(
            color: Color.black.opacity(0.2),
            radius: 16,
            x: 0,
            y: 8
        )
    }

    struct ShadowStyle {
        let color: Color
        let radius: CGFloat
        let x: CGFloat
        let y: CGFloat
    }
}

// MARK: - View Extensions for Easy Theme Access
extension View {
    func themeShadow(_ style: AppTheme.ShadowStyle) -> some View {
        self.shadow(color: style.color, radius: style.radius, x: style.x, y: style.y)
    }
}

// MARK: - Chart Color Helper
extension AppTheme.Colors {
    static func chartColor(at index: Int) -> Color {
        chartColors[index % chartColors.count]
    }
}
