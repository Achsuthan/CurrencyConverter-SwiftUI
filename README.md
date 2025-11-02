# Currency Converter

A SwiftUI-based iOS currency converter app that supports 150+ world currencies with real-time exchange rates.

## Screenshots

| Main Converter | With Keyboard | Currency List |
|:---:|:---:|:---:|
![Converter](screenshots/converter.png) | ![Keyboard](screenshots/keyboard.png) | ![Currency List](screenshots/currency_list.png) |

Search Results | Menu Options |
:---:|:---:|
![Search](screenshots/search.png) | ![Menu](screenshots/menu.png) |

## Features

- **Live Currency Conversion**: Convert between 150+ currencies with real-time exchange rates
- **Smart Caching**: Exchange rates are cached for 6 hours to minimize API calls and improve performance
- **Currency Swap**: Quickly swap source and target currencies with an animated button
- **Search Functionality**: Search currencies by code, name, or country
- **Auto-refresh**: Debounced input to update conversions smoothly as you type
- **Offline Support**: Uses cached rates when network is unavailable
- **Clean UI**: Modern SwiftUI interface with flag emojis for each currency

## Code Structure

### Models
- **Currency.swift**: Defines the currency model with 150+ pre-configured currencies, including code, name, country, and flag emoji. Includes search functionality.
- **StoredRates.swift**: Model for caching exchange rate data with timestamps
- **ExchangeRateResponse.swift**: API response model for decoding exchange rate data

### Services
- **ExchangeRateService.swift**: Singleton service that handles:
  - Fetching exchange rates from the ExchangeRate-API
  - Caching rates in UserDefaults
  - Cache expiry management (6 hours)
  - USD-based rate conversion

### ViewModels
- **CurrencyConverterViewModel.swift**: Main view model containing:
  - Currency selection state
  - Amount input/output handling
  - Conversion logic using cross-rates through USD
  - Debounced input processing
  - Loading and error states

### Views
- **ContentView.swift**: Main view with:
  - From/To currency sections
  - Amount input field
  - Converted amount display
  - Swap button
  - Toolbar with refresh and clear cache options

### UI Components
- **CurrencySelectorButton.swift**: Button displaying selected currency with flag, code, and country
- **SwapButton.swift**: Animated button to swap currencies
- **ExchangeRateInfoCard.swift**: Card displaying the current exchange rate
- **CurrencyCard.swift**: List item for currency picker
- **CurrencyPickerView.swift**: (Referenced but not shown) Modal sheet for selecting currencies with search

## Architecture

The app follows the MVVM (Model-View-ViewModel) pattern:

1. **Model Layer**: Currency data structures and API response models
2. **Service Layer**: Exchange rate fetching and caching logic
3. **ViewModel Layer**: Business logic for conversions and state management
4. **View Layer**: SwiftUI views and UI components

All currency conversions use USD as the base currency for cross-rate calculations (e.g., EUR to JPY = EUR→USD→JPY).

## API

Uses [ExchangeRate-API](https://www.exchangerate-api.com/) for real-time exchange rates with USD as the base currency.

## Requirements

- iOS 15.0+
- Xcode 13.0+
- Active internet connection for initial rate fetch
