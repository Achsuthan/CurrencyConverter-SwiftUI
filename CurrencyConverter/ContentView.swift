//
//  ContentView.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 29/10/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CurrencyConverterViewModel()
    @State private var showingFromCurrencyPicker = false
    @State private var showingToCurrencyPicker = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    fromSection
                    SwapButton { viewModel.swapCurrencies() }
                    toSection
                    rateInfoSection
                    Spacer(minLength: 50)
                }
                .padding(.vertical)
            }
            .dismissKeyboardOnTap()
            .navigationTitle("Currency Converter")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                keyboardToolbar
                menuToolbar
            }
            .sheet(isPresented: $showingFromCurrencyPicker) {
                fromCurrencyPicker
            }
            .sheet(isPresented: $showingToCurrencyPicker) {
                toCurrencyPicker
            }
        }
    }
    
    // MARK: - Sections
    
    private var fromSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("From")
            
            CurrencySelectorButton(  // Updated name
                action: {
                    hideKeyboard()
                    showingFromCurrencyPicker = true
                },
                currency: viewModel.fromCurrency
            )
            
            fromTextField
        }
        .padding(12)
    }
    
    private var toSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("To")
            
            CurrencySelectorButton(
                action: {
                    hideKeyboard()
                    showingToCurrencyPicker = true
                },
                currency: viewModel.toCurrency
            )
            
            toAmountDisplay
        }
        .padding(12)
    }
    
    @ViewBuilder
    private var rateInfoSection: some View {
        if let rate = viewModel.exchangeRate,
           !viewModel.fromAmount.isEmpty || !viewModel.toAmount.isEmpty {
            ExchangeRateInfoCard(
                fromCurrency: viewModel.fromCurrency,
                toCurrency: viewModel.toCurrency,
                rate: rate
            )
        }
    }
    
    // MARK: - Components
    
    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.caption)
            .foregroundColor(.secondary)
            .padding(.horizontal)
    }
    
    private var fromTextField: some View {
        TextField("0.00", text: $viewModel.fromAmount)
            .keyboardType(.decimalPad)
            .font(.system(size: 32, weight: .semibold))
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.blue, lineWidth: 2)
            )
            .padding(.horizontal)
            .onChange(of: viewModel.fromAmount) { _ in
                viewModel.onFromAmountChanged()
            }
    }
    
    private var toAmountDisplay: some View {
        ZStack {
            Text(viewModel.toAmount.isEmpty ? "0.00" : viewModel.toAmount)
                .font(.system(size: 32, weight: .semibold))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.clear, lineWidth: 2)
                )
                .padding(.horizontal)
                .opacity(viewModel.isLoading ? 0.5 : 1)
            
            if viewModel.isLoading {
                ProgressView()
            }
        }
    }
    
    // MARK: - Pickers
    
    private var fromCurrencyPicker: some View {
        CurrencyPickerView { currency in
            viewModel.fromCurrency = currency
            viewModel.onCurrencyChanged()
        }
    }
    
    private var toCurrencyPicker: some View {
        CurrencyPickerView { currency in
            viewModel.toCurrency = currency
            viewModel.onCurrencyChanged()
        }
    }
    
    // MARK: - Toolbar
    
    @ToolbarContentBuilder
    private var keyboardToolbar: some ToolbarContent {
        ToolbarItemGroup(placement: .keyboard) {
            Spacer()
            Button("Done") {
                hideKeyboard()
            }
        }
    }
    
    @ToolbarContentBuilder
    private var menuToolbar: some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            Menu {
                refreshButton
                clearCacheButton
            } label: {
                Image(systemName: "ellipsis.circle")
            }
        }
    }
    
    private var refreshButton: some View {
        Button {
            Task {
                await viewModel.refreshRates()
            }
        } label: {
            Label("Refresh Rates", systemImage: "arrow.clockwise")
        }
    }
    
    private var clearCacheButton: some View {
        Button(role: .destructive) {
            ExchangeRateService.shared.clearCache()
        } label: {
            Label("Clear Cache", systemImage: "trash")
        }
    }
}

// MARK: - Keyboard Dismiss Extension
extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
    
    func dismissKeyboardOnTap() -> some View {
        self.onTapGesture {
            hideKeyboard()
        }
    }
}

#Preview {
    ContentView()
}
