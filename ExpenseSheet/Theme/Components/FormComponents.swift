//
//  FormComponents.swift
//  ExpenseSheet
//
//  Created by Claude Code
//  Copyright © 2025 ExpenseSheet. All rights reserved.
//

import SwiftUI

/// Styled text field component
struct ThemedTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xs) {
            Text(title)
                .font(AppTheme.Typography.headline(weight: .medium))
                .foregroundColor(AppTheme.Colors.textPrimary)

            TextField(placeholder, text: $text)
                .font(AppTheme.Typography.body())
                .keyboardType(keyboardType)
                .padding(AppTheme.Spacing.sm)
                .background(AppTheme.Colors.secondaryBackground)
                .cornerRadius(AppTheme.CornerRadius.small)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.CornerRadius.small)
                        .stroke(AppTheme.Colors.divider, lineWidth: 1)
                )
        }
    }
}

/// Styled picker component
struct ThemedPicker<SelectionValue: Hashable>: View {
    let title: String
    @Binding var selection: SelectionValue
    let items: [(SelectionValue, String)]

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xs) {
            Text(title)
                .font(AppTheme.Typography.headline(weight: .medium))
                .foregroundColor(AppTheme.Colors.textPrimary)

            Picker(title, selection: $selection) {
                ForEach(items, id: \.0) { item in
                    Text(item.1).tag(item.0)
                }
            }
            .pickerStyle(MenuPickerStyle())
            .padding(AppTheme.Spacing.xs)
            .background(AppTheme.Colors.secondaryBackground)
            .cornerRadius(AppTheme.CornerRadius.small)
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.CornerRadius.small)
                    .stroke(AppTheme.Colors.divider, lineWidth: 1)
            )
        }
    }
}

/// Segmented control with theme styling
struct ThemedSegmentedControl: View {
    let title: String
    let options: [String]
    @Binding var selectedIndex: Int

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xs) {
            Text(title)
                .font(AppTheme.Typography.headline(weight: .medium))
                .foregroundColor(AppTheme.Colors.textPrimary)

            HStack(spacing: 0) {
                ForEach(0..<options.count, id: \.self) { index in
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedIndex = index
                        }
                    }) {
                        Text(options[index])
                            .font(AppTheme.Typography.callout)
                            .foregroundColor(selectedIndex == index ? .white : AppTheme.Colors.primary)
                            .padding(.vertical, AppTheme.Spacing.xs)
                            .frame(maxWidth: .infinity)
                            .background(selectedIndex == index ? AppTheme.Colors.primary : Color.clear)
                            .cornerRadius(AppTheme.CornerRadius.small)
                    }
                }
            }
            .padding(AppTheme.Spacing.xxs)
            .background(AppTheme.Colors.secondaryBackground)
            .cornerRadius(AppTheme.CornerRadius.small)
        }
    }
}

/// Date picker with theme styling
struct ThemedDatePicker: View {
    let title: String
    @Binding var date: Date
    var displayedComponents: DatePickerComponents = [.date]

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xs) {
            Text(title)
                .font(AppTheme.Typography.headline(weight: .medium))
                .foregroundColor(AppTheme.Colors.textPrimary)

            DatePicker("", selection: $date, displayedComponents: displayedComponents)
                .labelsHidden()
                .padding(AppTheme.Spacing.xs)
                .background(AppTheme.Colors.secondaryBackground)
                .cornerRadius(AppTheme.CornerRadius.small)
        }
    }
}

// MARK: - Preview
struct FormComponents_Previews: PreviewProvider {
    @State static var text = ""
    @State static var selection = 0
    @State static var segmentIndex = 0
    @State static var date = Date()

    static var previews: some View {
        ScrollView {
            VStack(spacing: AppTheme.Spacing.md) {
                ThemedTextField(
                    title: "Transaction",
                    placeholder: "Enter description",
                    text: $text
                )

                ThemedSegmentedControl(
                    title: "Type",
                    options: ["Expense", "Income"],
                    selectedIndex: $segmentIndex
                )

                ThemedDatePicker(
                    title: "Date",
                    date: $date
                )
            }
            .padding()
        }
    }
}
