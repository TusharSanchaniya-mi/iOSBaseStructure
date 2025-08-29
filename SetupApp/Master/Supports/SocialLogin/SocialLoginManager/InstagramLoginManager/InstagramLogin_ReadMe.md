#  InstagramLoginManager

#### Instagram Login Configuration step by step

* In order to use the API, we need to register an application on the [Instagram API Platform](https://developers.facebook.com/docs/instagram) and receive a CLIENT ID. The below form shows you how that screen looks like. I have filled it with some dummy details, so please use your own when registering your app. All the fields are mandatory.

* For the redirect_uri field please enter a valid domain, and write it down, because you will need it later.

  ![image](/SetupApp/images/Insta_1.png)
  
* After you enter all the required details, click on the Security tab right next to the Details tab and uncheck Disable implicit OAuth. It should be checked by default, as shown below. When you are done just click the Register button.

  ![image](/SetupApp/images/Insta_2.png)

* If your app was successfully registered you will be redirected to the Manage Clients screen where you can find your Client Info. Instagram defaults your API to Sandbox Mode. That means that you can only use 500 requests per hour per access token. If you want to read more about the limits you can find it under [Rate Limits.](https://developers.facebook.com/docs/instagram)

  ![image](/SetupApp/images/Insta_3.png)
  
* That limit will be sufficient for testing, but if you want to go live then you need to submit for Production Mode. To do that, Instagram wants you to finish your app, then record a video that shows how you use their API’s, and submit for review. You also need to select which permissions you will need. The submission process is similar to the Facebook API. You can find the submission form under Manage -> Permissions.

  ![image](/SetupApp/images/Insta_4.png)
  
* We are done with the Instagram API Platform.

  
  
