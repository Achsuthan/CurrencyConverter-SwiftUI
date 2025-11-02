//
//  CurrencyDetailsView.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 31/10/25.
//

import SwiftUI

struct ExchangeRateInfoCard: View {
    
    let fromCurrency: Currency
    let toCurrency: Currency
    let rate: Double
    
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .foregroundColor(.secondary)
                    .font(.caption)
                Text("Exchange Rate")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
                Text("1 \(fromCurrency.code) = \(rate, specifier: "%.4f") \(toCurrency.code)")
                    .font(.caption)
                    .fontWeight(.semibold)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

#Preview {
    VStack(spacing: 20) {
        ExchangeRateInfoCard(
            fromCurrency: Currency.allCurrencies.first(where: { $0.code == "USD" })!,
            toCurrency: Currency.allCurrencies.first(where: { $0.code == "EUR" })!,
            rate: 0.85
        )
        
        ExchangeRateInfoCard(
            fromCurrency: Currency.allCurrencies.first(where: { $0.code == "GBP" })!,
            toCurrency: Currency.allCurrencies.first(where: { $0.code == "JPY" })!,
            rate: 151.03
        )
    }
}

