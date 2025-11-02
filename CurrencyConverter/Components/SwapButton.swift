//
//  SwapButton.swift
//  CurrencyConverter
//
//  Created by Achsuthan Mahendran on 31/10/25.
//

import SwiftUI

struct SwapButton: View {
    
    let action: () -> Void
    
    var body: some View {
        
        Button {
            withAnimation(.spring(response: 0.3)) {
                action()
            }
        } label: {
            Image(systemName: "arrow.up.arrow.down.circle.fill")
                .font(.system(size: 40))
                .foregroundColor(.blue)
        }
    }
}

#Preview {
    VStack(spacing: 30) {
        SwapButton {
            debugPrint("Swapped!")
        }
    }
}

