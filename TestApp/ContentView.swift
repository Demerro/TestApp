//
//  ContentView.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 6.09.25.
//

import SwiftUI

struct ContentView: View {
    
    @AppStorage("isAuthenticated") private var isAuthenticated: Bool = false
    
    var body: some View {
        Group {
            if isAuthenticated {
                GiftsView()
            } else {
                SignInView { isAuthenticated = true }
            }
        }
        .animation(.easeInOut(duration: 0.3), value: isAuthenticated)
    }
}
