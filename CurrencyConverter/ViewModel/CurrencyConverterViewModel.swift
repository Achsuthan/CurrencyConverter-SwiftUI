//
//  CurrencyConverterViewModel.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 31/10/25.
//
import SwiftUI

@MainActor
class CurrencyConverterViewModel: ObservableObject {
    
    @Published var fromCurrency: Currency
    @Published var toCurrency: Currency
    @Published var fromAmount: String = ""
    @Published var toAmount: String = ""
    @Published var exchangeRate: Double?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var usdRates: [String: Double] = [:]
    
    private var task: Task<Void, Never>?
    private var isConverting = false
    
    init() {
        self.fromCurrency = Currency.allCurrencies.first(where: { $0.code == "USD" })!
        self.toCurrency = Currency.allCurrencies.first(where: { $0.code == "SGD" })!
        
        Task {
            await loadUSDRates()
        }
    }
    
    // MARK: - Load USD Rates
    func loadUSDRates() async {
        isLoading = true
        
        do {
            usdRates = try await ExchangeRateService.shared.getUSDRates()
            debugPrint("✅ Loaded \(usdRates.count) USD rates")
        } catch {
            errorMessage = "Failed to load rates"
            debugPrint("Error: \(error)")
        }
        
        isLoading = false
    }
    
    // MARK: - From Amount Changed
    func onFromAmountChanged() {
        guard !isConverting else {
            return
        }
        
        task?.cancel()
        
        guard !fromAmount.isEmpty,
              let amount = Double(fromAmount),
              amount >= 0 else {
            
            return
        }
        
        task = Task {
            try? await Task.sleep(nanoseconds: 300_000_000)
            
            guard !Task.isCancelled else { return }
            
            await convertFromToTo()
        }
    }
    
    // MARK: - Convert From → To
    private func convertFromToTo() async {
        guard !usdRates.isEmpty else {
            await loadUSDRates()
            return
        }
        
        guard let amount = Double(fromAmount) else { return }
        
        isConverting = true
        
        do {
            let rate = try calculateRate(from: fromCurrency.code, to: toCurrency.code)
            exchangeRate = rate
            
            let converted = amount * rate
            toAmount = formatAmount(converted)
            
            errorMessage = nil
        } catch {
            errorMessage = "Conversion failed"
        }
        
        isConverting = false
    }
    
    // MARK: - Format Amount (Smart Formatting)
    private func formatAmount(_ value: Double) -> String {
        let formatted = String(format: "%.2f", value)
        
        return formatted
    }
    
    // MARK: - Currency Changed
    func onCurrencyChanged() {
        Task {
            await convertFromToTo()
        }
    }
    
    // MARK: - Calculate Rate
    private func calculateRate(from: String, to: String) throws -> Double {
        if from == to {
            return 1.0
        }
        
        if from == "USD" {
            guard let toRate = usdRates[to] else {
                throw NSError(domain: "Rate not found", code: 404)
            }
            return toRate
        }
        
        if to == "USD" {
            guard let fromRate = usdRates[from] else {
                throw NSError(domain: "Rate not found", code: 404)
            }
            return 1 / fromRate
        }
        
        guard let fromRate = usdRates[from],
              let toRate = usdRates[to] else {
            throw NSError(domain: "Rate not found", code: 404)
        }
        
        return toRate / fromRate
    }
    
    // MARK: - Swap Currencies
    func swapCurrencies() {
        swap(&fromCurrency, &toCurrency)
        swap(&fromAmount, &toAmount)
        
        if let rate = exchangeRate {
            exchangeRate = 1 / rate
        }
    }
    
    // MARK: - Refresh
    func refreshRates() async {
        ExchangeRateService.shared.clearCache()
        await loadUSDRates()
    }
}
