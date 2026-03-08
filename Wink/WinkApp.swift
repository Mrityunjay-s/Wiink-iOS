//
//  WinkApp.swift
//  Wink
//
//  Created by Yokogawa on 02/03/26.
//

import SwiftUI

@main
struct WinkApp: App {
    var body: some Scene {
        WindowGroup {
            if #available(iOS 16.0, *) {
                NavigationStack {
                    LoginView()
                }
            } else {
                NavigationView {
                    LoginView()
                }
            }
        }
    }
}
