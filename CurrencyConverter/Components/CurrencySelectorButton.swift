//
//  CurrencyPickerCard.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 31/10/25.
//

import SwiftUI

struct CurrencySelectorButton: View {
    
    let action: () -> Void
    var currency: Currency
    
    var body: some View {
        
        Button {
            action()
        } label: {
            HStack {
                Text(currency.flag)
                    .font(.system(size: 40))
                VStack(alignment: .leading) {
                    Text(currency.code)
                        .foregroundStyle(.primary)
                        .font(.headline)
                    Text(currency.country)
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }
                Spacer()
                
                Image(systemName: "chevron.down")
                    .foregroundStyle(.secondary)
            }
            .contentShape(Rectangle())
            .padding(8)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CurrencySelectorButton(action: {
        debugPrint("Clicked currency")
    }, currency: Currency(code: "USD", name: "US", country: "United States", flag: "🇺🇸"))
}
