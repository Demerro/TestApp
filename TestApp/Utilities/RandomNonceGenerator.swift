//
//  RandomNonceGenerator.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 5.09.25.
//

import Foundation
import CryptoKit

func generateRandomNonce(length: Int = 32) -> String {
    precondition(length > 0)
    let charset = Array("0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._")
    var result = ""
    var remainingLength = length

    while remainingLength > 0 {
        var random: UInt8 = 0
        let status = SecRandomCopyBytes(kSecRandomDefault, 1, &random)
        if status != errSecSuccess {
            fatalError("Не удалось сгенерировать nonce. Ошибка: \(status)")
        }

        if random < charset.count {
            result.append(charset[Int(random)])
            remainingLength -= 1
        }
    }

    return result
}

func sha256(_ input: String) -> String {
    let hashed = SHA256.hash(data: Data(input.utf8))
    return hashed.map { String(format: "%02x", $0) }.joined()
}
