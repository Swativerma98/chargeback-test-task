//
//  Models.swift
//  Chargeback
//
//  Created by Swati on 16/09/25.
//

import SwiftUI

struct AppModel: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let icon: String
}

struct Category: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let icon: String
}

enum Frequency: String, CaseIterable, Identifiable {
    case weekly = "Weekly"
    case monthly = "Monthly"
    case annually = "Annually"

    var id: String { self.rawValue }
}

class SubscriptionData: ObservableObject {
    @Published var selectedApp: AppModel = AppModel(name: "Netflix", icon: "Netflix-symbol")
    @Published var amount: Double = 0.00
    @Published var selectedCategory: Category = Category(name: "Loan", icon: "creditcard.fill")
    @Published var startDate: Date = Date()
    @Published var frequency: Frequency = .weekly
    @Published var isActive: Bool = true
}

extension AppModel {
    static let availableApps = [
        AppModel(name: "Netflix", icon: "Netflix-symbol"),
        AppModel(name: "Spotify", icon: "spotify"),
        AppModel(name: "New York Times", icon: "newyork"),
        AppModel(name: "Wall Street Journal", icon: "wallstreet"),
        AppModel(name: "Hulu", icon: "hulu"),
        AppModel(name: "Apple", icon: "applelogo"),
        AppModel(name: "Amazon", icon: "amazon")
    ]
}

extension Category {
    static let availableCategories = [
        Category(name: "Subscription", icon: "subscription"),
        Category(name: "Utility", icon: "utility"),
        Category(name: "Card Payment", icon: "card"),
        Category(name: "Loan", icon: "loan"),
        Category(name: "Rent", icon: "rent")
    ]
}