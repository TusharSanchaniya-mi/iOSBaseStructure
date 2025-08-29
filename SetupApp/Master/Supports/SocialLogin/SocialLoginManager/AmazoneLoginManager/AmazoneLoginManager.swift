//
//  AmazoneLoginManager.swift
//  SetupApp
//
//  Created by MI-161 on 11/08/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import LoginWithAmazon

class AmazoneLoginManager: NSObject {
    
    fileprivate var completion: ((SocialLoginStatus)->())? = nil
    static let shared = AmazoneLoginManager()
    var viewcontroller : UIViewController?
    
    private override init(){}
    
    func requestForLogin(viewcontroller : UIViewController, completion: ((SocialLoginStatus)->())?){
        
        self.viewcontroller = viewcontroller
        self.completion = completion
        
        let request = AMZNAuthorizeRequest()
        request.scopes = [AMZNProfileScope.profile(), AMZNProfileScope.postalCode(), AMZNProfileScope.userID()]
        
        AMZNAuthorizationManager.shared().authorize(request) { rese, userDidCancel, err in
            if (userDidCancel || (err != nil)) {
                self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
            } else {
                
                let user =  SocialUser(socialID: rese?.user?.userID ?? "", idToken: rese?.token ?? "", fName: rese?.user?.name ?? "", lName: rese?.user?.name ?? "", email: rese?.user?.email ?? "", type: .Amazone, authCode: "")
                
                self.completion?(SocialLoginStatus(status: true, data: user, onProcess: .DirectResponse))
            }
        }
    }
    func requestForLogout() {
        
        AMZNAuthorizationManager.shared().signOut { (error) in
            if ((error) != nil) {
                print("error signing out from LWA: \(String(describing: error))")
            } else {
                print("Amazone signOut successfully")
            }
        }
    }
}
