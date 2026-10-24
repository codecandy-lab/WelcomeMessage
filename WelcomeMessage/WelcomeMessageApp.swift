//
//  WelcomeMessageApp.swift
//  WelcomeMessage
//
//  Firebase の部品コース「Remote Config」の最小アプリ。
//  アプリを出し直さずに、コンソールから文字と設定を変える。
//

import FirebaseCore
import SwiftUI

@main
struct WelcomeMessageApp: App {
    init() {
        // GoogleService-Info.plist を読んで Firebase をはじめる（plist が無いとここで止まる）
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
