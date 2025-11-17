//
//  PrimaryButton.swift
//  ExpenseSheet
//
//  Created by Claude Code
//  Copyright © 2025 ExpenseSheet. All rights reserved.
//

import SwiftUI

/// Reusable primary button component with consistent styling
struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    var isDisabled: Bool = false
    var isFullWidth: Bool = true

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppTheme.Typography.headline(weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: isFullWidth ? .infinity : nil)
                .padding(.vertical, AppTheme.Spacing.sm)
                .padding(.horizontal, AppTheme.Spacing.lg)
                .background(isDisabled ? AppTheme.Colors.textSecondary : AppTheme.Colors.primary)
                .cornerRadius(AppTheme.CornerRadius.medium)
                .themeShadow(AppTheme.Shadow.small)
        }
        .disabled(isDisabled)
    }
}

/// Secondary button style with outline
struct SecondaryButton: View {
    let title: String
    let action: () -> Void
    var isFullWidth: Bool = true

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppTheme.Typography.headline(weight: .medium))
                .foregroundColor(AppTheme.Colors.primary)
                .frame(maxWidth: isFullWidth ? .infinity : nil)
                .padding(.vertical, AppTheme.Spacing.sm)
                .padding(.horizontal, AppTheme.Spacing.lg)
                .background(Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.CornerRadius.medium)
                        .stroke(AppTheme.Colors.primary, lineWidth: 2)
                )
        }
    }
}

/// Icon button for actions
struct IconButton: View {
    let systemName: String
    let action: () -> Void
    var size: CGFloat = 44
    var backgroundColor: Color = AppTheme.Colors.primary

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: size, height: size)
                .background(backgroundColor)
                .clipShape(Circle())
                .themeShadow(AppTheme.Shadow.medium)
        }
    }
}

// MARK: - Preview
struct ButtonPreviews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            PrimaryButton(title: "Save Transaction", action: {})
            SecondaryButton(title: "Cancel", action: {})
            IconButton(systemName: "plus", action: {})
        }
        .padding()
    }
}
