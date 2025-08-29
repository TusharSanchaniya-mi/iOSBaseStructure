#  GoogleLoginManager

## This GoogleLoginManager is used for google login and logout and The steps used to integrate GoogleLoginManager login in our iOS app are given below.

...
###### Setup Google Sign-In SDK Installation:
...

## Creating OAuth Client ID for Google Sign-In

* After performing the SDK installation, you will need an OAuth client ID and an iOS URL scheme so that you can continue with the configuration in Xcode.
* Head over to Google APIs Console and create a project for your sample app. If you have already created a project, you can also select it from the project list.

 ![image](/SetupApp/images/Google_1.png)
 
* After you have created/selected a project, you also need to configure the OAuth consent screen. Follow the steps as shown in the image below to choose your app user type and then create the OAuth consent screen.
 
  ![image](/SetupApp/images/Google_2.png)
  
* In the OAuth consent screen information page, fill in the application name, and then click “save”. This application name will be the name being shown in the Google Sign-in form when a user tries to sign in using your app.
 
  ![image](/SetupApp/images/Google_3.png)
  
* Once finished configuring the OAuth consent screen, it is time to create the OAuth client ID. You can follow the steps as shown in the image below to navigate to the OAuth client ID creation page.

  ![image](/SetupApp/images/Google_4.png)
  
* Once you reach the OAuth client ID creation page, go ahead and select “iOS” as application type, fill in the name and also your sample app bundle ID and then click “create”.

  ![image](/SetupApp/images/Google_5.png)
  
* Copy the OAuth client ID and iOS URL scheme you just create and keep them in somewhere easily reachable, you will need both of them in just a bit.

  ![image](/SetupApp/images/Google_6.png)

* With that you have completed the OAuth client ID creation process, we can now head back to Xcode and proceed with the configuration.


## Google Sign-In SDK Configuration in Xcode

* Google Sign-in requires a custom URL Scheme to be added to your project. To add the custom scheme, follow the steps shown in the image below, and fill in the iOS URL scheme that you obtained while creating the OAuth client ID.

  ![image](/SetupApp/images/Google_7.png)
  
* Here configuration part is finished.

