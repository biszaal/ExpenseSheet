//
//  TransactionViewModel.swift
//  ExpenseSheet
//
//  Created by Claude Code
//  Copyright © 2025 ExpenseSheet. All rights reserved.
//

import SwiftUI
import CoreData
import Combine

/// ViewModel for managing transaction data and business logic
class TransactionViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var transactions: [TransactionData] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    // MARK: - Private Properties
    private let viewContext: NSManagedObjectContext
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Initialization
    init(context: NSManagedObjectContext) {
        self.viewContext = context
    }

    // MARK: - Transaction Operations

    /// Adds a new transaction
    func addTransaction(
        transaction: String,
        price: Float,
        category: String,
        method: String,
        type: String,
        will: String,
        day: Int,
        month: Int,
        year: Int
    ) {
        let newTransaction = TransactionData(context: viewContext)
        newTransaction.transaction = transaction
        newTransaction.price = price
        newTransaction.category = category
        newTransaction.method = method
        newTransaction.type = type
        newTransaction.will = will
        newTransaction.day = Int16(day)
        newTransaction.month = Int16(month)
        newTransaction.year = Int16(year)
        newTransaction.order = Int16(getNextOrderValue())

        saveContext()
    }

    /// Deletes a transaction
    func deleteTransaction(_ transaction: TransactionData) {
        viewContext.delete(transaction)
        saveContext()
    }

    /// Updates an existing transaction
    func updateTransaction(
        _ transaction: TransactionData,
        transaction: String? = nil,
        price: Float? = nil,
        category: String? = nil,
        method: String? = nil
    ) {
        if let transaction = transaction {
            transaction.transaction = transaction
        }
        if let price = price {
            transaction.price = price
        }
        if let category = category {
            transaction.category = category
        }
        if let method = method {
            transaction.method = method
        }

        saveContext()
    }

    // MARK: - Data Fetching

    /// Fetches transactions for a specific date range
    func fetchTransactions(
        startDate: Date? = nil,
        endDate: Date? = nil,
        category: String? = nil
    ) -> [TransactionData] {
        let request: NSFetchRequest<TransactionData> = TransactionData.fetchRequest()
        var predicates: [NSPredicate] = []

        // Add date range predicates if provided
        if let startDate = startDate {
            let calendar = Calendar.current
            let components = calendar.dateComponents([.day, .month, .year], from: startDate)
            if let day = components.day, let month = components.month, let year = components.year {
                predicates.append(NSPredicate(format: "day >= %d AND month >= %d AND year >= %d", day, month, year))
            }
        }

        if let endDate = endDate {
            let calendar = Calendar.current
            let components = calendar.dateComponents([.day, .month, .year], from: endDate)
            if let day = components.day, let month = components.month, let year = components.year {
                predicates.append(NSPredicate(format: "day <= %d AND month <= %d AND year <= %d", day, month, year))
            }
        }

        // Add category filter if provided
        if let category = category {
            predicates.append(NSPredicate(format: "category == %@", category))
        }

        if !predicates.isEmpty {
            request.predicate = NSCompoundPredicate(andPredicateWithSubpredicates: predicates)
        }

        request.sortDescriptors = [NSSortDescriptor(keyPath: \TransactionData.order, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            errorMessage = "Failed to fetch transactions: \(error.localizedDescription)"
            return []
        }
    }

    /// Calculates total expenses for a specific period
    func calculateTotal(
        for month: Int? = nil,
        year: Int? = nil,
        category: String? = nil,
        will: String? = nil
    ) -> Float {
        let request: NSFetchRequest<TransactionData> = TransactionData.fetchRequest()
        var predicates: [NSPredicate] = []

        if let month = month {
            predicates.append(NSPredicate(format: "month == %d", month))
        }

        if let year = year {
            predicates.append(NSPredicate(format: "year == %d", year))
        }

        if let category = category {
            predicates.append(NSPredicate(format: "category == %@", category))
        }

        if let will = will {
            predicates.append(NSPredicate(format: "will == %@", will))
        }

        if !predicates.isEmpty {
            request.predicate = NSCompoundPredicate(andPredicateWithSubpredicates: predicates)
        }

        do {
            let transactions = try viewContext.fetch(request)
            return transactions.reduce(0) { $0 + $1.price }
        } catch {
            errorMessage = "Failed to calculate total: \(error.localizedDescription)"
            return 0
        }
    }

    /// Gets spending by category for analytics
    func getSpendingByCategory(month: Int, year: Int) -> [(category: String, amount: Float)] {
        let request: NSFetchRequest<TransactionData> = TransactionData.fetchRequest()
        request.predicate = NSPredicate(format: "month == %d AND year == %d", month, year)

        do {
            let transactions = try viewContext.fetch(request)
            var categoryTotals: [String: Float] = [:]

            for transaction in transactions {
                if let category = transaction.category {
                    categoryTotals[category, default: 0] += transaction.price
                }
            }

            return categoryTotals.map { (category: $0.key, amount: $0.value) }
                .sorted { $0.amount > $1.amount }
        } catch {
            errorMessage = "Failed to get spending by category: \(error.localizedDescription)"
            return []
        }
    }

    // MARK: - Private Helpers

    private func saveContext() {
        do {
            try viewContext.save()
        } catch {
            errorMessage = "Failed to save: \(error.localizedDescription)"
            print("Error saving context: \(error)")
        }
    }

    private func getNextOrderValue() -> Int {
        let request: NSFetchRequest<TransactionData> = TransactionData.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \TransactionData.order, ascending: false)]
        request.fetchLimit = 1

        do {
            if let lastTransaction = try viewContext.fetch(request).first {
                return Int(lastTransaction.order) + 1
            }
        } catch {
            print("Error fetching last order: \(error)")
        }

        return 0
    }
}
