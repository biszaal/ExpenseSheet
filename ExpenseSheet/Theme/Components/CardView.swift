//
//  CardView.swift
//  ExpenseSheet
//
//  Created by Claude Code
//  Copyright © 2025 ExpenseSheet. All rights reserved.
//

import SwiftUI

/// Reusable card container with consistent styling
struct CardView<Content: View>: View {
    let content: Content
    var padding: CGFloat = AppTheme.Spacing.md

    init(padding: CGFloat = AppTheme.Spacing.md, @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .background(AppTheme.Colors.cardBackground)
            .cornerRadius(AppTheme.CornerRadius.medium)
            .themeShadow(AppTheme.Shadow.small)
    }
}

/// Transaction card component
struct TransactionCard: View {
    let transaction: String
    let category: String
    let amount: String
    let date: String
    var onDelete: (() -> Void)?

    var body: some View {
        HStack(spacing: AppTheme.Spacing.sm) {
            // Icon
            Circle()
                .fill(AppTheme.Colors.primary.opacity(0.1))
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: categoryIcon(for: category))
                        .foregroundColor(AppTheme.Colors.primary)
                        .font(.system(size: 20))
                )

            // Transaction Details
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xxs) {
                Text(transaction)
                    .font(AppTheme.Typography.headline(weight: .medium))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                    .lineLimit(1)

                HStack(spacing: AppTheme.Spacing.xxs) {
                    Text(category)
                        .font(AppTheme.Typography.caption(weight: .regular))
                        .foregroundColor(AppTheme.Colors.textSecondary)

                    Text("•")
                        .foregroundColor(AppTheme.Colors.textTertiary)

                    Text(date)
                        .font(AppTheme.Typography.caption(weight: .regular))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
            }

            Spacer()

            // Amount
            Text(amount)
                .font(AppTheme.Typography.headline(weight: .bold))
                .foregroundColor(AppTheme.Colors.primary)
        }
        .padding(AppTheme.Spacing.sm)
        .background(AppTheme.Colors.cardBackground)
        .cornerRadius(AppTheme.CornerRadius.medium)
    }

    private func categoryIcon(for category: String) -> String {
        switch category.lowercased() {
        case "food": return "fork.knife"
        case "education": return "book.fill"
        case "transportation": return "car.fill"
        case "bills": return "doc.text.fill"
        case "entertainment": return "tv.fill"
        default: return "dollarsign.circle.fill"
        }
    }
}

/// Summary card for displaying metrics
struct SummaryCard: View {
    let title: String
    let value: String
    let icon: String
    var color: Color = AppTheme.Colors.primary

    var body: some View {
        VStack(spacing: AppTheme.Spacing.xs) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)

            Text(value)
                .font(AppTheme.Typography.title(weight: .bold))
                .foregroundColor(AppTheme.Colors.textPrimary)

            Text(title)
                .font(AppTheme.Typography.caption(weight: .medium))
                .foregroundColor(AppTheme.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.cardBackground)
        .cornerRadius(AppTheme.CornerRadius.medium)
        .themeShadow(AppTheme.Shadow.small)
    }
}

// MARK: - Preview
struct CardView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            CardView {
                Text("This is a card")
                    .font(AppTheme.Typography.body())
            }

            TransactionCard(
                transaction: "Grocery Shopping",
                category: "Food",
                amount: "$45.20",
                date: "Today"
            )

            SummaryCard(
                title: "Total Expenses",
                value: "$1,234.56",
                icon: "chart.bar.fill"
            )
        }
        .padding()
        .background(AppTheme.Colors.background)
    }
}
