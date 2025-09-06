//
//  CategoryItem.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 5.09.25.
//

import SwiftUI

struct CategoryItem: View {
    
    let image: Image
    let likeAction: () -> Void
    
    var body: some View {
        image
            .resizable()
            .scaledToFit()
            .overlay(alignment: .topTrailing) {
                Button(action: likeAction) {
                    Images.heart
                        .foregroundStyle(Color.white)
                }
                .tint(Color.black.opacity(0.5))
                .clipShape(.circle)
                .buttonStyle(.borderedProminent)
                .padding(.trailing, 5.0)
                .padding(.top, 10.0)
            }
    }
}

extension CategoryItem {
    
    private struct Images {
        static let heart = Image(systemName: "heart")
    }
}
