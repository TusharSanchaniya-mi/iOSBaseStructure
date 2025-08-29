//
//  GoogleLoginManager.swift
//  GoogleLogin
//
//  Created by mac-00020 on 08/01/20.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import UIKit
import GoogleSignIn

class GoogleLoginManager: NSObject  {
    
    let clientID =  "281114100658-mqjv6r7dm51s66dhvk7pr3vhpnemn88b.apps.googleusercontent.com"
    static let shared = GoogleLoginManager()
    fileprivate var completion: ((SocialLoginStatus)->())? = nil
    
    private override init(){}
    
    func requestForLogin(viewcontroller : UIViewController, completion: ((SocialLoginStatus)->())?){
        
        self.completion = completion
     
        GIDSignIn.sharedInstance.configuration = GIDConfiguration(clientID: clientID)
        
        GIDSignIn.sharedInstance.signIn(withPresenting: viewcontroller) { result,err  in
            
            if err == nil {
                var userGmail = SocialUser(
                    socialID: result?.user.userID ?? "",
                    idToken: result?.user.idToken?.tokenString ?? "",
                    fName: result?.user.profile?.givenName ?? "",
                    lName: result?.user.profile?.familyName ?? "",
                    email: result?.user.profile?.email ?? "",
                    type: .Google,
                    authCode: ""
                )
                
                if ((result?.user.profile?.hasImage) != nil) {
                    userGmail.image = result?.user.profile?.imageURL(withDimension: 300)?.absoluteString ?? ""
                }
                self.completion?(SocialLoginStatus(status: true, data: userGmail, onProcess: .DirectResponse))
            } else {
                self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
            }
        }
    }
    
    func requestForLogout(){
        GIDSignIn.sharedInstance.signOut()
        print("Google signOut successfully")
    }
}
