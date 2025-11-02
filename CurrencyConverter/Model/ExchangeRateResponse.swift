//
//  ExchangeRateResponse.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 31/10/25.
//

import Foundation

struct ExchangeRateResponse: Codable {
    let result: String
    let baseCode: String
    let conversionRates: [String: Double]
    
    enum CodingKeys: String, CodingKey {
        case result
        case baseCode = "base_code"
        case conversionRates = "conversion_rates"
    }
}

