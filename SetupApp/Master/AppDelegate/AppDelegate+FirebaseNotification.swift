//
//  AppDelegate+FirebaseNotification.swift
//  SetupApp
//
//  Created by mac-00020 on 28/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import UserNotifications
import Firebase
import FirebaseMessaging


/// This class will have only contains firebase Notification set up:- register for notifications, FCM token and Response receive
//MARK: SET UP FOR FCM NOTIFICATIONS

extension AppDelegate : MessagingDelegate {
    
    func registerFirbasePushNotifications() {
        self.registerForPushNotifications()
        Messaging.messaging().delegate = self
        updateFirestorePushTokenIfNeeded()
    }

   func updateFirestorePushTokenIfNeeded() {
        if let token = Messaging.messaging().fcmToken {
            print(token)
        }
    }
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        print("Firebase registration token: \(fcmToken ?? "")")
    }


    func messaging(_ messaging: Messaging, didReceive remoteMessage: MessagingDelegate) {
        print("Received data message: \(remoteMessage.description)")
    }
}
