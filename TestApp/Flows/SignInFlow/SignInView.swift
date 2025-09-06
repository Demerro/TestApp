//
//  SignInView.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 4.09.25.
//

import SwiftUI

struct SignInView: View {
    
    @State private var viewModel = SignInViewModel()
    
    let onSkip: () -> Void
    
    var body: some View {
        ZStack {
            Color.darkBlueVeryLight
                .ignoresSafeArea()
            
            Image(.backgroundCircle)
                .resizable()
                .scaledToFit()
                .offset(y: 50.0)
            
            Image(.rose)
                .resizable()
                .scaledToFit()
                .frame(width: 170.0)
                .offset(y: -20.0)
            
            VStack {
                skipContainer
                
                headerContainer
                
                Spacer()
                
                VStack(spacing: 15.0) {
                    buttonsContainer
                    
                    termsAndPrivacyText
                        .frame(maxWidth: 200.0)
                        .multilineTextAlignment(.center)
                }
                
                Spacer()
                    .frame(height: 100.0)
            }
            .padding(.horizontal, 20.0)
        }
        .alert(Locale.errorOccurred, isPresented: $viewModel.errorOccurred, presenting: viewModel.error) { error in
            Button(Locale.ok, role: .cancel) {
                viewModel.errorOccurred = false
                viewModel.error = nil
            }
        } message: { error in
            Text(error.localizedDescription)
        }
    }
    
    private var skipContainer: some View {
        HStack {
            Spacer()
            
            Button(Locale.skip, action: onSkip)
                .font(.body)
        }
    }
    
    private var headerContainer: some View {
        VStack(alignment: .leading, spacing: 20.0) {
            Text(Locale.welcome)
                .font(.title2)
                .foregroundStyle(Color.darkBlueDark)
            
            Text(Locale.description)
                .foregroundStyle(Color.darkBlueLightGray)
                .font(.baseText)
        }
    }
    
    private var buttonsContainer: some View {
        VStack(spacing: 8.0) {
            VendorButton(style: .apple) {
                viewModel.signInWithApple()
            }
            .font(.body2)
            .frame(height: 56.0)
            
            VendorButton(style: .google) {
                viewModel.signInWithGoogle()
            }
            .font(.body2)
            .frame(height: 56.0)
        }
    }
    
    private var termsAndPrivacyText: some View {
        var attributedString = AttributedString(Locale.termsAndPrivacy)
        
        attributedString.foregroundColor = .darkBlueLightGray
        attributedString.font = .caption
        
        if let termsRange = attributedString.range(of: Locale.termsOfUse) {
            attributedString[termsRange].underlineStyle = .single
            attributedString[termsRange].foregroundColor = .darkBlue
        }
        
        if let privacyRange = attributedString.range(of: Locale.privacyPolicy) {
            attributedString[privacyRange].underlineStyle = .single
            attributedString[privacyRange].foregroundColor = .darkBlue
        }
        
        return Text(attributedString)
    }
}

extension SignInView {
    
    private struct Locale {
        static let skip = "Skip"
        static let welcome = "WELCOME"
        static let description = "Enter your phone number. We will send you an SMS with a confirmation code to this number."
        static let termsAndPrivacy = "By continuing, you agree to Assetsy's Terms of Use and Privacy Policy"
        static let termsOfUse = "Terms of Use"
        static let privacyPolicy = "Privacy Policy"
        static let errorOccurred = "An error occurred"
        static let ok = "OK"
    }
}
