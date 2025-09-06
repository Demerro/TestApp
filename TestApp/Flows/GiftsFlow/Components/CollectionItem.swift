//
//  CollectionItem.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 5.09.25.
//

import SwiftUI

struct CollectionItem: View {
    
    let image: Image
    let title: String
    
    var body: some View {
        VStack {
            image
                .frame(height: 80.0)
            
            Text(title)
                .font(.menu4)
                .multilineTextAlignment(.center)
                .foregroundStyle(Color.darkBlueDark)
        }
        .frame(width: 80.0)
    }
}
