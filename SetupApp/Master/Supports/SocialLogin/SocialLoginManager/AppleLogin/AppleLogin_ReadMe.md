# AppleLoginManager

#### Apple Login Configuration step by step

* Sign In with Apple allows users to set up an account and sign in to your apps and websites with their Apple ID.

**1.** Enabling Sign In with Apple ID

* There are two ways using which you can enable Sign In with Apple ID Capability.

**Using Apple Developer Account**

* Create a certificate signing request
    * Steps
        * Choose Keychain Access > Certificate Assistant > Request a Certificate from a Certificate Authority.
        * In the Certificate Assistant dialog, enter an email address in the User Email Address field.
        * In the Common Name field, enter a name for the key (for example, Gita Kumar Dev Key).
        * Leave the CA Email Address field empty.
        * Choose “Saved to disk,” then click Continue.

  ![image](/SetupApp/images/CSR_1.png)
  
* First, Here you need Apple account and using this account we will create certificate, AppID, provisioning profile.

* Once successfully created it. Store it at safe place after that create certificate from [Certificates, Identifiers & Profiles](https://idmsa.apple.com/IDMSWebAuth/signin?appIdKey=891bd3417a7776362562d2197f89480a8547b108fd934911bcbea0110d07f757&path=%2Faccount%2F&rv=1).
 
* Certificate :- The certificates resource represents the digital certificates you use to sign your iOS or Mac apps for development and distribution. You can create new certificates, revoke existing certificates, and download certificates.

  ![image](/SetupApp/images/Certificate_1.png)
  
  ![image](/SetupApp/images/Certificate_2.png)

You can edit your App ID configurations in [Certificates, Identifiers & Profiles](https://idmsa.apple.com/IDMSWebAuth/signin?appIdKey=891bd3417a7776362562d2197f89480a8547b108fd934911bcbea0110d07f757&path=%2Faccount%2F&rv=1).

  ![image](/SetupApp/images/Apple_Login_1.png)
  
  Now You can create your Provisioning profile after above process.Here first select valid AppID after that select certificate then create provisioning profile.
  
  ![image](/SetupApp/images/Certificate_3.png)
  
**2.** Using Xcode
* Open your Xcode Project.
* Project Navigator→ Select Project → Select Target.
* In Project Editor, Click Signing & Capabilities.
* Add Capability by clicking the + button. Search for Sign In with Apple Capability in Capability Library.
* Double-click the capability to add.

**3.** Sign In with Apple Entitlement

* You need to add entitlement if you enable capability using apple developer account. If you configure capabilities using Xcode, Xcode manages the related entitlements so you don’t need to edit the entitlements file or an App ID directly.

````

<?xml version=”1.0" encoding=”UTF-8"?>
<!DOCTYPE plist PUBLIC “-//Apple//DTD PLIST 1.0//EN” “http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version=”1.0">
<dict>
<key>com.apple.developer.applesignin</key>
<array>
<string>Default</string>
</array>
</dict>
</plist>

````


