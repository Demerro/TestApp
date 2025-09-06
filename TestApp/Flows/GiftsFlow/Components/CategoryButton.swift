//
//  CategoryButton.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 5.09.25.
//

import SwiftUI

struct CategoryButton: View {
    
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 3.0) {
                Text(title)
                
                Images.chevronDown
            }
            .foregroundStyle(.darkBlueDark)
            .font(.menu3)
        }
        .tint(Color.darkBlueVeryLight)
        .buttonStyle(.borderedProminent)
        .clipShape(.capsule)
    }
}

extension CategoryButton {
    
    private struct Images {
        static let chevronDown = Image(systemName: "chevron.down")
    }
}
