//
//  SignInViewModel.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 5.09.25.
//

import Foundation
import os.log
import AuthenticationServices
import GoogleSignIn
import Firebase
import FirebaseAuth

@Observable
final class SignInViewModel: NSObject {
    
    private let userDefaults = UserDefaults.standard
    
    private var randomNonce = ""
    
    var error: Error? = nil
    var errorOccurred = false
}

extension SignInViewModel {
    
    func signInWithApple() {
        randomNonce = generateRandomNonce()
        
        let request = ASAuthorizationAppleIDProvider().createRequest()
        request.requestedScopes = [.fullName, .email]
        request.nonce = sha256(randomNonce)
        
        let controller = ASAuthorizationController(authorizationRequests: [request])
        controller.delegate = self
        controller.presentationContextProvider = self
        controller.performRequests()
    }
    
    func signInWithGoogle() {
        guard let rootViewController = window?.rootViewController,
              let clientID = FirebaseApp.app()?.options.clientID
        else {
            preconditionFailure("There is no root view controller or client ID")
        }
        GIDSignIn.sharedInstance.configuration = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.signIn(withPresenting: rootViewController) { [weak self] result, error in
            guard let self else { return }
            
            if let error {
                errorOccurred = true
                self.error = error
                Logger.signIn.error("Error during Google sign-in: \(error)")
                return
            }
            
            guard let idToken = result?.user.idToken?.tokenString else {
                assertionFailure("Unable to fetch identity token")
                return
            }
            
            authenticate(with: OAuthProvider.credential(providerID: .google, idToken: idToken))
        }
    }
}

extension SignInViewModel {
    
    private var window: UIWindow? {
        UIApplication.shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow }
            .first
    }
}

extension SignInViewModel {
    
    private func authenticate(with credential: OAuthCredential) {
        Auth.auth().signIn(with: credential) { [weak self] _, error in
            guard let self else { return }
            if let error {
                errorOccurred = true
                self.error = error
                Logger.signIn.error("Error during Firebase sign-in: \(error)")
            } else {
                userDefaults.set(true, forKey: UserDefaultsKey.isAuthenticated)
                Logger.signIn.info("Successfully signed in")
            }
        }
    }
}

extension SignInViewModel: ASAuthorizationControllerDelegate {
    
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        guard let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential,
              let token = appleIDCredential.identityToken,
              let idTokenString = String(data: token, encoding: .utf8)
        else {
            assertionFailure("Unable to fetch identity token")
            return
        }
        authenticate(with: OAuthProvider.credential(providerID: .apple, idToken: idTokenString, rawNonce: randomNonce))
    }
    
    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        errorOccurred = true
        self.error = error
        Logger.signIn.error("Error during Apple sign-in: \(error)")
    }
}

extension SignInViewModel: ASAuthorizationControllerPresentationContextProviding {
    
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        window ?? ASPresentationAnchor()
    }
}

extension SignInViewModel {
    
    private struct UserDefaultsKey {
        static let isAuthenticated = "isAuthenticated"
    }
}

extension Logger {
    
    static let signIn = Logger(subsystem: Bundle.main.bundleIdentifier!, category: "SignIn")
}
