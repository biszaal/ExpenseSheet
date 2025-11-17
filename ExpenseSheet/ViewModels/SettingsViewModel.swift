//
//  SettingsViewModel.swift
//  ExpenseSheet
//
//  Created by Claude Code
//  Copyright © 2025 ExpenseSheet. All rights reserved.
//

import SwiftUI
import CoreData
import Combine

/// ViewModel for managing app settings and configuration
class SettingsViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var currencySymbol: String
    @Published var categories: [CategoriesData] = []
    @Published var creditCards: [CreditCardsData] = []
    @Published var debitCards: [DebitCardsData] = []
    @Published var hideAds: Bool

    // MARK: - Private Properties
    private let viewContext: NSManagedObjectContext
    private let userDefaults = UserDefaults.standard

    // MARK: - Initialization
    init(context: NSManagedObjectContext) {
        self.viewContext = context
        self.currencySymbol = userDefaults.string(forKey: "symbol") ?? "$"
        self.hideAds = userDefaults.bool(forKey: "hideAds")

        loadCategories()
        loadPaymentMethods()
    }

    // MARK: - Currency Management

    func updateCurrencySymbol(_ symbol: String) {
        currencySymbol = symbol
        userDefaults.set(symbol, forKey: "symbol")
    }

    // MARK: - Category Management

    func loadCategories() {
        let request: NSFetchRequest<CategoriesData> = CategoriesData.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "order", ascending: true)]

        do {
            categories = try viewContext.fetch(request)
        } catch {
            print("Error loading categories: \(error)")
        }
    }

    func addCategory(_ name: String) {
        let newCategory = CategoriesData(context: viewContext)
        newCategory.name = name
        newCategory.order = Int16(categories.count)

        saveContext()
        loadCategories()
    }

    func deleteCategory(_ category: CategoriesData) {
        viewContext.delete(category)
        saveContext()
        loadCategories()
    }

    // MARK: - Payment Method Management

    func loadPaymentMethods() {
        // Load credit cards
        let creditRequest: NSFetchRequest<CreditCardsData> = CreditCardsData.fetchRequest()
        creditRequest.sortDescriptors = [NSSortDescriptor(key: "order", ascending: true)]

        do {
            creditCards = try viewContext.fetch(creditRequest)
        } catch {
            print("Error loading credit cards: \(error)")
        }

        // Load debit cards
        let debitRequest: NSFetchRequest<DebitCardsData> = DebitCardsData.fetchRequest()
        debitRequest.sortDescriptors = [NSSortDescriptor(key: "order", ascending: true)]

        do {
            debitCards = try viewContext.fetch(debitRequest)
        } catch {
            print("Error loading debit cards: \(error)")
        }
    }

    func addCreditCard(_ name: String) {
        let newCard = CreditCardsData(context: viewContext)
        newCard.name = name
        newCard.order = Int16(creditCards.count)

        saveContext()
        loadPaymentMethods()
    }

    func addDebitCard(_ name: String) {
        let newCard = DebitCardsData(context: viewContext)
        newCard.name = name
        newCard.order = Int16(debitCards.count)

        saveContext()
        loadPaymentMethods()
    }

    func deleteCreditCard(_ card: CreditCardsData) {
        viewContext.delete(card)
        saveContext()
        loadPaymentMethods()
    }

    func deleteDebitCard(_ card: DebitCardsData) {
        viewContext.delete(card)
        saveContext()
        loadPaymentMethods()
    }

    // MARK: - Ad Management

    func setHideAds(_ hide: Bool) {
        hideAds = hide
        userDefaults.set(hide, forKey: "hideAds")
    }

    // MARK: - Private Helpers

    private func saveContext() {
        do {
            try viewContext.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }
}
