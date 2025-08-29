#  APNS Push Notification Setup in AppDelegate

This code snippet provides an example of how to set up push notifications in an iOS app using Swift. It includes the configuration of Apple Push Notification Service (APNS) and handling of remote notifications in the AppDelegate.


##Prerequisites

Before implementing push notifications in your iOS app, make sure you have the following prerequisites in place:

Xcode with a configured iOS project.
An Apple Developer account with the necessary certificates and provisioning profiles for push notifications.



## Getting Started
Import Necessary Frameworks:

Ensure that you import the required frameworks at the top of your AppDelegate file:

import UIKit
import UserNotifications



## APNS Configuration:

Inside your AppDelegate extension, you'll find the functions and configurations related to push notifications.

registerForPushNotifications(): This function is responsible for requesting user authorization for notifications and registering the app for remote notifications. Depending on the iOS version, it uses either UNUserNotificationCenter (iOS 10 and later) or UIUserNotificationSettings (prior to iOS 10) to handle notification settings.

application(_:didRegisterForRemoteNotificationsWithDeviceToken:): This method is called when the app successfully registers for remote notifications. It extracts the device token, which is essential for sending push notifications to the device.

application(_:didFailToRegisterForRemoteNotificationsWithError:): If there is an error while registering for remote notifications, this method will be called.

userNotificationCenter(_:didReceive:withCompletionHandler:): This function is part of the UNUserNotificationCenterDelegate protocol and is called when a notification is received while the app is running. You can customize its behavior to handle notifications as needed.



## Usage

To integrate push notifications into your app using this code, follow these steps:

Import the AppDelegate+Notification.swift file into your Xcode project.

Configure your Apple Developer account with the necessary certificates and provisioning profiles for push notifications.

Call registerForPushNotifications() within your app's startup logic, such as in the application(_:didFinishLaunchingWithOptions:) method of your AppDelegate.

Handle notifications within the userNotificationCenter(_:didReceive:withCompletionHandler:) method as per your app's requirements.

Test your app's push notification functionality on a physical device or a simulator.
