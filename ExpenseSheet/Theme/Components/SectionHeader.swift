//
//  SectionHeader.swift
//  ExpenseSheet
//
//  Created by Claude Code
//  Copyright © 2025 ExpenseSheet. All rights reserved.
//

import SwiftUI

/// Reusable section header component
struct SectionHeader: View {
    let title: String
    var subtitle: String? = nil
    var action: (() -> Void)? = nil
    var actionTitle: String = "See All"

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xxs) {
                Text(title)
                    .font(AppTheme.Typography.title(weight: .bold))
                    .foregroundColor(AppTheme.Colors.textPrimary)

                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(AppTheme.Typography.caption(weight: .regular))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
            }

            Spacer()

            if let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(AppTheme.Typography.callout)
                        .foregroundColor(AppTheme.Colors.primary)
                }
            }
        }
    }
}

/// Simple divider with consistent styling
struct ThemeDivider: View {
    var body: some View {
        Divider()
            .background(AppTheme.Colors.divider)
    }
}

/// Empty state view for lists
struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 60))
                .foregroundColor(AppTheme.Colors.textTertiary)

            VStack(spacing: AppTheme.Spacing.xs) {
                Text(title)
                    .font(AppTheme.Typography.title(weight: .bold))
                    .foregroundColor(AppTheme.Colors.textPrimary)

                Text(message)
                    .font(AppTheme.Typography.body(weight: .regular))
                    .foregroundColor(AppTheme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
            }

            if let actionTitle = actionTitle, let action = action {
                PrimaryButton(title: actionTitle, action: action, isFullWidth: false)
                    .padding(.top, AppTheme.Spacing.sm)
            }
        }
        .padding(AppTheme.Spacing.xl)
    }
}

// MARK: - Preview
struct SectionHeader_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: AppTheme.Spacing.lg) {
            SectionHeader(
                title: "Recent Transactions",
                subtitle: "Last 7 days",
                action: {},
                actionTitle: "See All"
            )

            ThemeDivider()

            EmptyStateView(
                icon: "doc.text.magnifyingglass",
                title: "No Transactions Yet",
                message: "Start tracking your expenses by adding your first transaction",
                actionTitle: "Add Transaction",
                action: {}
            )
        }
        .padding()
    }
}
