//
//  ExchangeRateService.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 31/10/25.
//
import Foundation

class ExchangeRateService {
    static let shared = ExchangeRateService()
    
    private let apiKey = "fa8bb333549b655c4dad49fe"
    private let expiryHours: Double = 6
    private let baseCurrency = "USD"
    
    // MARK: - Get All USD Rates
    func getUSDRates() async throws -> [String: Double] {
        
        if let cached = getCachedRates() {
            debugPrint("✅ Using cached USD rates (\(cached.count) rates)")
            return cached
        }
        
        debugPrint("🌐 Fetching USD rates from API")
        let rates = try await fetchFromAPI()
        
        saveRates(rates)
        
        return rates
    }
    
    // MARK: - Private Methods
    
    private func fetchFromAPI() async throws -> [String: Double] {
        let urlString = "https://v6.exchangerate-api.com/v6/\(apiKey)/latest/\(baseCurrency)"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        struct Response: Codable {
            let conversion_rates: [String: Double]
        }
        
        let response = try JSONDecoder().decode(Response.self, from: data)
        
        return response.conversion_rates
    }
    
    private func saveRates(_ rates: [String: Double]) {
        let data = StoredRates(rates: rates, timestamp: Date())
        
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: "usd_rates")
            debugPrint("💾 Saved \(rates.count) USD rates to UserDefaults")
        }
    }
    
    private func getCachedRates() -> [String: Double]? {
        guard let data = UserDefaults.standard.data(forKey: "usd_rates"),
              let stored = try? JSONDecoder().decode(StoredRates.self, from: data) else {
            return nil
        }
        
        let hoursSinceCache = Date().timeIntervalSince(stored.timestamp) / 3600
        
        if hoursSinceCache > expiryHours {
            debugPrint("⏰ Cache expired (\(Int(hoursSinceCache)) hours old)")
            return nil
        }
        
        return stored.rates
    }
    
    func clearCache() {
        UserDefaults.standard.removeObject(forKey: "usd_rates")
        debugPrint("🗑️ Cache cleared")
    }
}

