#  FBLoginManager

## This FBLoginManager is used for facebook login and logout and The steps used to integrate Facebook login in our iOS app are given below.

...
###### Setup Facebook app:
...
 1. Setup Facebook app
* The first step is to register our application with Facebook. For this purpose, we need to navigate to https://developers.facebook.com/apps/ and click on the "Add a new app" button.

 ![image](/SetupApp/images/Screenshot-Create-App.png)

* Here, we need to provide the app information like app display name, email and business account.
* Once we provide all the details, our app will be created. To set up our platform as iOS, we need to navigate to settings -> basic in the left pane of the screen and click Add Platform button and select iOS as the platform.

 ![image](/SetupApp/images/Basic_info.png)

* Once we select the iOS platform, a web form will open, which prompts us to provide iOS app bundle id, device store ids, etc. Here, we need to copy the bundle id from the XCode app's target and paste it into the bundle id field. However, we have to ensure that bundle id is the same as we have provided in the XCode project target.

 ![image](/SetupApp/images/App_Info.png)

* This is all the setup that is required to be done on Facebook. Now, we will configure the demo application on XCode, which uses a Facebook login.

 2. Configure Your Project
     Configure the Info.plist file with an XML snippet that contains data about your app.
     * Right-click Info.plist, and choose Open As ▸ Source Code.
     * Copy and paste the following XML snippet into the body of your file ( <dict>...</dict>).
    
```
<key>CFBundleURLTypes</key>
<array>
  <dict>
  <key>CFBundleURLSchemes</key>
  <array>
    <string>fbAPP-ID</string>
  </array>
  </dict>
</array>
<key>FacebookAppID</key>
<string>APP-ID</string>
<key>FacebookClientToken</key>
<string>CLIENT-TOKEN</string>
<key>FacebookDisplayName</key>
<string>APP-NAME</string>

````

* In <array><string> in the key [CFBundleURLSchemes], replace APP-ID with your App ID.
* In <string> in the key FacebookAppID, replace APP-ID with your App ID.
* In <string> in the key FacebookClientToken, replace CLIENT-TOKEN with the value found under Settings > Advanced > Client Token in your App Dashboard.
* In <string> in the key FacebookDisplayName, replace APP-NAME with the name of your app.
To use any of the Facebook dialogs (e.g., Login, Share, App Invites, etc.) that can perform an app switch to Facebook apps, your application's Info.plist also needs to include the following:

```
<key>LSApplicationQueriesSchemes</key>
<array>
  <string>fbapi</string>
  <string>fb-messenger-share-api</string>
</array>

````

