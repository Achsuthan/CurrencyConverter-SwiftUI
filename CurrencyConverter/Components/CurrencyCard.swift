//
//  CurrencyCard.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 31/10/25.
//

import SwiftUI

struct CurrencyCard: View {
    let currency: Currency
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                Text(currency.flag)
                    .font(.system(size: 28))
                    .frame(width: 44, height: 44)
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 4) {
                    Text(currency.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                    Text(currency.country)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()
            }
            .padding(.vertical, 6)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CurrencyCard(currency: Currency(code: "USD", name: "USD", country: "United States", flag: "USD")) {
        debugPrint("Currency tapped")
    }
}
