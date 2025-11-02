//
//  Currency.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 29/10/25.
//

import Foundation

struct Currency: Identifiable, Hashable {
    let id = UUID()
    let code: String
    let name: String
    let country: String
    let flag: String
    
    var displayName: String {
        "\(flag) \(code)"
    }
    
    static let allCurrencies: [Currency] = [
        Currency(code: "AED", name: "UAE Dirham", country: "United Arab Emirates", flag: "🇦🇪"),
        Currency(code: "AFN", name: "Afghan Afghani", country: "Afghanistan", flag: "🇦🇫"),
        Currency(code: "ALL", name: "Albanian Lek", country: "Albania", flag: "🇦🇱"),
        Currency(code: "AMD", name: "Armenian Dram", country: "Armenia", flag: "🇦🇲"),
        Currency(code: "ANG", name: "Netherlands Antillian Guilder", country: "Netherlands Antilles", flag: "🇳🇱"),
        Currency(code: "AOA", name: "Angolan Kwanza", country: "Angola", flag: "🇦🇴"),
        Currency(code: "ARS", name: "Argentine Peso", country: "Argentina", flag: "🇦🇷"),
        Currency(code: "AUD", name: "Australian Dollar", country: "Australia", flag: "🇦🇺"),
        Currency(code: "AWG", name: "Aruban Florin", country: "Aruba", flag: "🇦🇼"),
        Currency(code: "AZN", name: "Azerbaijani Manat", country: "Azerbaijan", flag: "🇦🇿"),
        Currency(code: "BAM", name: "Bosnia and Herzegovina Mark", country: "Bosnia and Herzegovina", flag: "🇧🇦"),
        Currency(code: "BBD", name: "Barbados Dollar", country: "Barbados", flag: "🇧🇧"),
        Currency(code: "BDT", name: "Bangladeshi Taka", country: "Bangladesh", flag: "🇧🇩"),
        Currency(code: "BGN", name: "Bulgarian Lev", country: "Bulgaria", flag: "🇧🇬"),
        Currency(code: "BHD", name: "Bahraini Dinar", country: "Bahrain", flag: "🇧🇭"),
        Currency(code: "BIF", name: "Burundian Franc", country: "Burundi", flag: "🇧🇮"),
        Currency(code: "BMD", name: "Bermudian Dollar", country: "Bermuda", flag: "🇧🇲"),
        Currency(code: "BND", name: "Brunei Dollar", country: "Brunei", flag: "🇧🇳"),
        Currency(code: "BOB", name: "Bolivian Boliviano", country: "Bolivia", flag: "🇧🇴"),
        Currency(code: "BRL", name: "Brazilian Real", country: "Brazil", flag: "🇧🇷"),
        Currency(code: "BSD", name: "Bahamian Dollar", country: "Bahamas", flag: "🇧🇸"),
        Currency(code: "BTN", name: "Bhutanese Ngultrum", country: "Bhutan", flag: "🇧🇹"),
        Currency(code: "BWP", name: "Botswana Pula", country: "Botswana", flag: "🇧🇼"),
        Currency(code: "BYN", name: "Belarusian Ruble", country: "Belarus", flag: "🇧🇾"),
        Currency(code: "BZD", name: "Belize Dollar", country: "Belize", flag: "🇧🇿"),
        Currency(code: "CAD", name: "Canadian Dollar", country: "Canada", flag: "🇨🇦"),
        Currency(code: "CDF", name: "Congolese Franc", country: "Democratic Republic of the Congo", flag: "🇨🇩"),
        Currency(code: "CHF", name: "Swiss Franc", country: "Switzerland", flag: "🇨🇭"),
        Currency(code: "CLP", name: "Chilean Peso", country: "Chile", flag: "🇨🇱"),
        Currency(code: "CNY", name: "Chinese Renminbi", country: "China", flag: "🇨🇳"),
        Currency(code: "COP", name: "Colombian Peso", country: "Colombia", flag: "🇨🇴"),
        Currency(code: "CRC", name: "Costa Rican Colon", country: "Costa Rica", flag: "🇨🇷"),
        Currency(code: "CUP", name: "Cuban Peso", country: "Cuba", flag: "🇨🇺"),
        Currency(code: "CVE", name: "Cape Verdean Escudo", country: "Cape Verde", flag: "🇨🇻"),
        Currency(code: "CZK", name: "Czech Koruna", country: "Czech Republic", flag: "🇨🇿"),
        Currency(code: "DJF", name: "Djiboutian Franc", country: "Djibouti", flag: "🇩🇯"),
        Currency(code: "DKK", name: "Danish Krone", country: "Denmark", flag: "🇩🇰"),
        Currency(code: "DOP", name: "Dominican Peso", country: "Dominican Republic", flag: "🇩🇴"),
        Currency(code: "DZD", name: "Algerian Dinar", country: "Algeria", flag: "🇩🇿"),
        Currency(code: "EGP", name: "Egyptian Pound", country: "Egypt", flag: "🇪🇬"),
        Currency(code: "ERN", name: "Eritrean Nakfa", country: "Eritrea", flag: "🇪🇷"),
        Currency(code: "ETB", name: "Ethiopian Birr", country: "Ethiopia", flag: "🇪🇹"),
        Currency(code: "EUR", name: "Euro", country: "European Union", flag: "🇪🇺"),
        Currency(code: "FJD", name: "Fiji Dollar", country: "Fiji", flag: "🇫🇯"),
        Currency(code: "FKP", name: "Falkland Islands Pound", country: "Falkland Islands", flag: "🇫🇰"),
        Currency(code: "FOK", name: "Faroese Króna", country: "Faroe Islands", flag: "🇫🇴"),
        Currency(code: "GBP", name: "Pound Sterling", country: "United Kingdom", flag: "🇬🇧"),
        Currency(code: "GEL", name: "Georgian Lari", country: "Georgia", flag: "🇬🇪"),
        Currency(code: "GGP", name: "Guernsey Pound", country: "Guernsey", flag: "🇬🇬"),
        Currency(code: "GHS", name: "Ghanaian Cedi", country: "Ghana", flag: "🇬🇭"),
        Currency(code: "GIP", name: "Gibraltar Pound", country: "Gibraltar", flag: "🇬🇮"),
        Currency(code: "GMD", name: "Gambian Dalasi", country: "The Gambia", flag: "🇬🇲"),
        Currency(code: "GNF", name: "Guinean Franc", country: "Guinea", flag: "🇬🇳"),
        Currency(code: "GTQ", name: "Guatemalan Quetzal", country: "Guatemala", flag: "🇬🇹"),
        Currency(code: "GYD", name: "Guyanese Dollar", country: "Guyana", flag: "🇬🇾"),
        Currency(code: "HKD", name: "Hong Kong Dollar", country: "Hong Kong", flag: "🇭🇰"),
        Currency(code: "HNL", name: "Honduran Lempira", country: "Honduras", flag: "🇭🇳"),
        Currency(code: "HRK", name: "Croatian Kuna", country: "Croatia", flag: "🇭🇷"),
        Currency(code: "HTG", name: "Haitian Gourde", country: "Haiti", flag: "🇭🇹"),
        Currency(code: "HUF", name: "Hungarian Forint", country: "Hungary", flag: "🇭🇺"),
        Currency(code: "IDR", name: "Indonesian Rupiah", country: "Indonesia", flag: "🇮🇩"),
        Currency(code: "ILS", name: "Israeli New Shekel", country: "Israel", flag: "🇮🇱"),
        Currency(code: "IMP", name: "Manx Pound", country: "Isle of Man", flag: "🇮🇲"),
        Currency(code: "INR", name: "Indian Rupee", country: "India", flag: "🇮🇳"),
        Currency(code: "IQD", name: "Iraqi Dinar", country: "Iraq", flag: "🇮🇶"),
        Currency(code: "IRR", name: "Iranian Rial", country: "Iran", flag: "🇮🇷"),
        Currency(code: "ISK", name: "Icelandic Króna", country: "Iceland", flag: "🇮🇸"),
        Currency(code: "JEP", name: "Jersey Pound", country: "Jersey", flag: "🇯🇪"),
        Currency(code: "JMD", name: "Jamaican Dollar", country: "Jamaica", flag: "🇯🇲"),
        Currency(code: "JOD", name: "Jordanian Dinar", country: "Jordan", flag: "🇯🇴"),
        Currency(code: "JPY", name: "Japanese Yen", country: "Japan", flag: "🇯🇵"),
        Currency(code: "KES", name: "Kenyan Shilling", country: "Kenya", flag: "🇰🇪"),
        Currency(code: "KGS", name: "Kyrgyzstani Som", country: "Kyrgyzstan", flag: "🇰🇬"),
        Currency(code: "KHR", name: "Cambodian Riel", country: "Cambodia", flag: "🇰🇭"),
        Currency(code: "KID", name: "Kiribati Dollar", country: "Kiribati", flag: "🇰🇮"),
        Currency(code: "KMF", name: "Comorian Franc", country: "Comoros", flag: "🇰🇲"),
        Currency(code: "KRW", name: "South Korean Won", country: "South Korea", flag: "🇰🇷"),
        Currency(code: "KWD", name: "Kuwaiti Dinar", country: "Kuwait", flag: "🇰🇼"),
        Currency(code: "KYD", name: "Cayman Islands Dollar", country: "Cayman Islands", flag: "🇰🇾"),
        Currency(code: "KZT", name: "Kazakhstani Tenge", country: "Kazakhstan", flag: "🇰🇿"),
        Currency(code: "LAK", name: "Lao Kip", country: "Laos", flag: "🇱🇦"),
        Currency(code: "LBP", name: "Lebanese Pound", country: "Lebanon", flag: "🇱🇧"),
        Currency(code: "LKR", name: "Sri Lanka Rupee", country: "Sri Lanka", flag: "🇱🇰"),
        Currency(code: "LRD", name: "Liberian Dollar", country: "Liberia", flag: "🇱🇷"),
        Currency(code: "LSL", name: "Lesotho Loti", country: "Lesotho", flag: "🇱🇸"),
        Currency(code: "LYD", name: "Libyan Dinar", country: "Libya", flag: "🇱🇾"),
        Currency(code: "MAD", name: "Moroccan Dirham", country: "Morocco", flag: "🇲🇦"),
        Currency(code: "MDL", name: "Moldovan Leu", country: "Moldova", flag: "🇲🇩"),
        Currency(code: "MGA", name: "Malagasy Ariary", country: "Madagascar", flag: "🇲🇬"),
        Currency(code: "MKD", name: "Macedonian Denar", country: "North Macedonia", flag: "🇲🇰"),
        Currency(code: "MMK", name: "Burmese Kyat", country: "Myanmar", flag: "🇲🇲"),
        Currency(code: "MNT", name: "Mongolian Tögrög", country: "Mongolia", flag: "🇲🇳"),
        Currency(code: "MOP", name: "Macanese Pataca", country: "Macau", flag: "🇲🇴"),
        Currency(code: "MRU", name: "Mauritanian Ouguiya", country: "Mauritania", flag: "🇲🇷"),
        Currency(code: "MUR", name: "Mauritian Rupee", country: "Mauritius", flag: "🇲🇺"),
        Currency(code: "MVR", name: "Maldivian Rufiyaa", country: "Maldives", flag: "🇲🇻"),
        Currency(code: "MWK", name: "Malawian Kwacha", country: "Malawi", flag: "🇲🇼"),
        Currency(code: "MXN", name: "Mexican Peso", country: "Mexico", flag: "🇲🇽"),
        Currency(code: "MYR", name: "Malaysian Ringgit", country: "Malaysia", flag: "🇲🇾"),
        Currency(code: "MZN", name: "Mozambican Metical", country: "Mozambique", flag: "🇲🇿"),
        Currency(code: "NAD", name: "Namibian Dollar", country: "Namibia", flag: "🇳🇦"),
        Currency(code: "NGN", name: "Nigerian Naira", country: "Nigeria", flag: "🇳🇬"),
        Currency(code: "NIO", name: "Nicaraguan Córdoba", country: "Nicaragua", flag: "🇳🇮"),
        Currency(code: "NOK", name: "Norwegian Krone", country: "Norway", flag: "🇳🇴"),
        Currency(code: "NPR", name: "Nepalese Rupee", country: "Nepal", flag: "🇳🇵"),
        Currency(code: "NZD", name: "New Zealand Dollar", country: "New Zealand", flag: "🇳🇿"),
        Currency(code: "OMR", name: "Omani Rial", country: "Oman", flag: "🇴🇲"),
        Currency(code: "PAB", name: "Panamanian Balboa", country: "Panama", flag: "🇵🇦"),
        Currency(code: "PEN", name: "Peruvian Sol", country: "Peru", flag: "🇵🇪"),
        Currency(code: "PGK", name: "Papua New Guinean Kina", country: "Papua New Guinea", flag: "🇵🇬"),
        Currency(code: "PHP", name: "Philippine Peso", country: "Philippines", flag: "🇵🇭"),
        Currency(code: "PKR", name: "Pakistani Rupee", country: "Pakistan", flag: "🇵🇰"),
        Currency(code: "PLN", name: "Polish Złoty", country: "Poland", flag: "🇵🇱"),
        Currency(code: "PYG", name: "Paraguayan Guaraní", country: "Paraguay", flag: "🇵🇾"),
        Currency(code: "QAR", name: "Qatari Riyal", country: "Qatar", flag: "🇶🇦"),
        Currency(code: "RON", name: "Romanian Leu", country: "Romania", flag: "🇷🇴"),
        Currency(code: "RSD", name: "Serbian Dinar", country: "Serbia", flag: "🇷🇸"),
        Currency(code: "RUB", name: "Russian Ruble", country: "Russia", flag: "🇷🇺"),
        Currency(code: "RWF", name: "Rwandan Franc", country: "Rwanda", flag: "🇷🇼"),
        Currency(code: "SAR", name: "Saudi Riyal", country: "Saudi Arabia", flag: "🇸🇦"),
        Currency(code: "SBD", name: "Solomon Islands Dollar", country: "Solomon Islands", flag: "🇸🇧"),
        Currency(code: "SCR", name: "Seychellois Rupee", country: "Seychelles", flag: "🇸🇨"),
        Currency(code: "SDG", name: "Sudanese Pound", country: "Sudan", flag: "🇸🇩"),
        Currency(code: "SEK", name: "Swedish Krona", country: "Sweden", flag: "🇸🇪"),
        Currency(code: "SGD", name: "Singapore Dollar", country: "Singapore", flag: "🇸🇬"),
        Currency(code: "SHP", name: "Saint Helena Pound", country: "Saint Helena", flag: "🇸🇭"),
        Currency(code: "SLE", name: "Sierra Leonean Leone", country: "Sierra Leone", flag: "🇸🇱"),
        Currency(code: "SOS", name: "Somali Shilling", country: "Somalia", flag: "🇸🇴"),
        Currency(code: "SRD", name: "Surinamese Dollar", country: "Suriname", flag: "🇸🇷"),
        Currency(code: "SSP", name: "South Sudanese Pound", country: "South Sudan", flag: "🇸🇸"),
        Currency(code: "STN", name: "São Tomé and Príncipe Dobra", country: "São Tomé and Príncipe", flag: "🇸🇹"),
        Currency(code: "SYP", name: "Syrian Pound", country: "Syria", flag: "🇸🇾"),
        Currency(code: "SZL", name: "Eswatini Lilangeni", country: "Eswatini", flag: "🇸🇿"),
        Currency(code: "THB", name: "Thai Baht", country: "Thailand", flag: "🇹🇭"),
        Currency(code: "TJS", name: "Tajikistani Somoni", country: "Tajikistan", flag: "🇹🇯"),
        Currency(code: "TMT", name: "Turkmenistan Manat", country: "Turkmenistan", flag: "🇹🇲"),
        Currency(code: "TND", name: "Tunisian Dinar", country: "Tunisia", flag: "🇹🇳"),
        Currency(code: "TOP", name: "Tongan Paʻanga", country: "Tonga", flag: "🇹🇴"),
        Currency(code: "TRY", name: "Turkish Lira", country: "Turkey", flag: "🇹🇷"),
        Currency(code: "TTD", name: "Trinidad and Tobago Dollar", country: "Trinidad and Tobago", flag: "🇹🇹"),
        Currency(code: "TVD", name: "Tuvaluan Dollar", country: "Tuvalu", flag: "🇹🇻"),
        Currency(code: "TWD", name: "New Taiwan Dollar", country: "Taiwan", flag: "🇹🇼"),
        Currency(code: "TZS", name: "Tanzanian Shilling", country: "Tanzania", flag: "🇹🇿"),
        Currency(code: "UAH", name: "Ukrainian Hryvnia", country: "Ukraine", flag: "🇺🇦"),
        Currency(code: "UGX", name: "Ugandan Shilling", country: "Uganda", flag: "🇺🇬"),
        Currency(code: "USD", name: "United States Dollar", country: "United States", flag: "🇺🇸"),
        Currency(code: "UYU", name: "Uruguayan Peso", country: "Uruguay", flag: "🇺🇾"),
        Currency(code: "UZS", name: "Uzbekistani So'm", country: "Uzbekistan", flag: "🇺🇿"),
        Currency(code: "VES", name: "Venezuelan Bolívar Soberano", country: "Venezuela", flag: "🇻🇪"),
        Currency(code: "VND", name: "Vietnamese Đồng", country: "Vietnam", flag: "🇻🇳"),
        Currency(code: "VUV", name: "Vanuatu Vatu", country: "Vanuatu", flag: "🇻🇺"),
        Currency(code: "WST", name: "Samoan Tālā", country: "Samoa", flag: "🇼🇸"),
        Currency(code: "XAF", name: "Central African CFA Franc", country: "CEMAC", flag: "🌍"),
        Currency(code: "XCD", name: "East Caribbean Dollar", country: "Organisation of Eastern Caribbean States", flag: "🏝️"),
        Currency(code: "XDR", name: "Special Drawing Rights", country: "International Monetary Fund", flag: "🌐"),
        Currency(code: "XOF", name: "West African CFA franc", country: "CFA", flag: "🌍"),
        Currency(code: "XPF", name: "CFP Franc", country: "Collectivités d'Outre-Mer", flag: "🇫🇷"),
        Currency(code: "YER", name: "Yemeni Rial", country: "Yemen", flag: "🇾🇪"),
        Currency(code: "ZAR", name: "South African Rand", country: "South Africa", flag: "🇿🇦"),
        Currency(code: "ZMW", name: "Zambian Kwacha", country: "Zambia", flag: "🇿🇲"),
        Currency(code: "ZWL", name: "Zimbabwean Dollar", country: "Zimbabwe", flag: "🇿🇼")
    ]
    
    static func search(query: String, in currencies: [Currency] = allCurrencies) -> [Currency] {
            // Return all if search is empty
            guard !query.isEmpty else { return currencies }
            
            let lowercasedQuery = query.lowercased().trimmingCharacters(in: .whitespaces)
            
            return currencies.filter { currency in
                currency.code.lowercased().contains(lowercasedQuery) ||
                currency.name.lowercased().contains(lowercasedQuery) ||
                currency.country.lowercased().contains(lowercasedQuery)
            }
        }
}


