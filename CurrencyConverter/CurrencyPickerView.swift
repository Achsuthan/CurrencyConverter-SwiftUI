//
//  CurrencyPickerView.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 29/10/25.
//

import SwiftUI

struct CurrencyPickerView: View {
    
    @State private var searchText: String = ""
    
    @Environment(\.dismiss) private var dismiss
    
    var onSelect: (Currency) -> Void
    
    var body: some View {
        NavigationView {
            List(Currency.search(query: searchText)) { currency in
                CurrencyCard(currency: currency) {
                    onSelect(currency)
                    dismiss()
                }
            }
            .listStyle(.plain)
            .navigationTitle("Select Currency")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
        .searchable(text: $searchText)
    }
}

#Preview {
    CurrencyPickerView { selectedCurrency in
        debugPrint("Selected: \(selectedCurrency.code) - \(selectedCurrency.name)")
    }
}
