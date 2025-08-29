//
//  AppDelegate+Notification.swift
//  SetupApp
//
//  Created by mac-00020 on 28/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import UserNotifications

//MARK: APNS CONFIGURATION

extension AppDelegate {
    
    //MARK: NOTIFICATION REGISTERATION
    
    func registerForPushNotifications() {
        
        UNUserNotificationCenter.current().delegate = self
        
        if #available(iOS 10.0, *) {
            let center = UNUserNotificationCenter.current()
            let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
            center.requestAuthorization(options: authOptions) {
                [weak self] granted, error in
                guard let _ = self else { return }
                print("Permission granted: \(granted)")
                guard granted else { return }
            }
            UIApplication.shared.registerForRemoteNotifications()
        } else {
            let settings: UIUserNotificationSettings =
                UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
            UIApplication.shared.registerUserNotificationSettings(settings)
        }
    }
}

extension AppDelegate : UNUserNotificationCenterDelegate {
    
    func application(_ application: UIApplication,
                     didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        
        let tokenParts = deviceToken.map { data in String(format: "%02.2hhx", data) }
        let token = tokenParts.joined()
        print("Device Token: \(token)")
    }
    
    func application(_ application: UIApplication,
                     didFailToRegisterForRemoteNotificationsWithError error: Error) {
        
        print("Failed to register: \(error)")
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        print(response)
        
        completionHandler()
    }

}
