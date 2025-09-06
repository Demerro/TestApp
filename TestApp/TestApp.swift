//
//  TestApp.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 4.09.25.
//

import SwiftUI
import Firebase

@main
struct TestApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
