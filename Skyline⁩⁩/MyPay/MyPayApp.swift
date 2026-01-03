//
//  SkylineApp.swift
//  Skyline
//
//  Created by abdallah negm on 20/12/2024.
//

import SwiftUI
import FirebaseCore
import Firebase

// إعداد AppDelegate لتكوين Firebase
class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        FirebaseApp.configure()
        return true
    }
}

@main
struct MyPayApp: App {
    // تسجيل AppDelegate لتكوين Firebase
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate

    var body: some Scene {
        WindowGroup {
            MainTabBarView() // جعل MainTabBarView نقطة البداية للتطبيق
        }
    }
}
