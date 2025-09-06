//
//  VendorButton.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 5.09.25.
//

import SwiftUI

struct VendorButton: View {
    
    let style: VendorButton.Style
    
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                if style == .apple {
                    Images.appleLogo
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(Color.black)
                        .frame(height: 24.0)
                } else if style == .google {
                    Images.googleLogo
                        .resizable()
                        .scaledToFit()
                        .frame(height: 24.0)
                }
                
                Text(style == .apple ? Locale.appleButtonTitle : Locale.googleButtonTitle)
                    .foregroundStyle(Color.black)
                    .font(.system(size: 17.0, weight: .medium))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .tint(Color.white)
    }
}

extension VendorButton {
    
    enum Style {
        case apple
        case google
    }
}

extension VendorButton {
    
    private struct Locale {
        static let appleButtonTitle = "Continue with Apple"
        static let googleButtonTitle = "Continue with Google"
    }
}

extension VendorButton {
    
    private struct Images {
        static let appleLogo = Image(systemName: "apple.logo")
        static let googleLogo = Image(.googleLogo)
    }
}
