#  Firebase Cloud Messaging (FCM) Setup in AppDelegate

This code snippet demonstrates how to set up Firebase Cloud Messaging (FCM) for push notifications in an iOS app using Swift. It includes the configuration of Firebase, registering for FCM notifications, handling FCM token updates, and receiving FCM messages.


## Prerequisites
Before integrating Firebase Cloud Messaging into your iOS app, ensure the following prerequisites are met:

Xcode with a configured iOS project.
A Firebase project set up on the Firebase Console.
The Firebase SDK added to your Xcode project as per Firebase's installation instructions.


## Getting Started
Import Necessary Frameworks:

Ensure you import the required frameworks at the top of your AppDelegate file:

import UIKit
import UserNotifications
import Firebase
import FirebaseMessaging


## Firebase Configuration:

In your Firebase project on the Firebase Console, make sure you have your iOS app added and the configuration file (GoogleService-Info.plist) downloaded and added to your Xcode project.

Initialize Firebase in your AppDelegate's application(_:didFinishLaunchingWithOptions:) method:

FirebaseApp.configure()


## FCM Setup:

Inside your AppDelegate extension, you'll find the following functions and configurations for FCM:

registerFirbasePushNotifications(): This function is responsible for setting up FCM. It calls registerForPushNotifications() to register for system push notifications, sets the MessagingDelegate to receive FCM callbacks, and updates the Firestore token if needed.

updateFirestorePushTokenIfNeeded(): This method checks if an FCM token is available and can be used to update your server or Firestore with the token.

messaging(_:didReceiveRegistrationToken:): This function is called when the FCM token is refreshed. You can use this token to send push notifications to the device.

messaging(_:didReceive remoteMessage:): This function is called when a data message is received from FCM. You can handle the message data as per your app's requirements.



- To integrate Firebase Cloud Messaging (FCM) into your app using this code, follow these steps:

Set up Firebase in your Firebase Console and add your iOS app.

Download the GoogleService-Info.plist file and add it to your Xcode project.

Import the AppDelegate+Notification.swift file into your Xcode project, where you have already integrated Firebase.

Call registerFirbasePushNotifications() within your app's startup logic, such as in the application(_:didFinishLaunchingWithOptions:) method of your AppDelegate.

Implement the necessary logic to handle FCM messages and tokens as required by your app.

Test your app's FCM functionality on a physical device.
