//
//  StoredRates.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 31/10/25.
//

import Foundation

// MARK: - Model
struct StoredRates: Codable {
    let rates: [String: Double]
    let timestamp: Date
}
