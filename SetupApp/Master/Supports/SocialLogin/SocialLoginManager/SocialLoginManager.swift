//
//  SocialLoginManager.swift
//  SetupApp
//
//  Created by mac-00020 on 08/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import FBSDKLoginKit
import Alamofire


enum SocialType {
    case None
    case Login
    case SignUp
    case DirectResponse
}

struct SocialLoginStatus {
    
    var status : Bool
    var data : SocialUser?
    var onProcess : SocialType
    init(status:Bool,data:SocialUser?,onProcess:SocialType) {
        self.status = status
        self.data = data
        self.onProcess = onProcess
    }
}
struct SocialLogoutStatus {
    
    var status : Bool
    var error : Error?
    init(status:Bool,error:Error?) {
        self.status = status
        self.error = error
    }
}

enum LoginType : Int {
    case Normal = 1
    case Facebook
    case Google
    case Apple
    case Amazone
    case Instagram
}

class SocialLoginManager: NSObject {
    
    static let shared = SocialLoginManager()
    var completion: ((SocialLoginStatus)->())? = nil
    var requestBlock: ((SocialLoginStatus)->())? = nil
    
    private override init(){}
    
    // Login
    func requestForLogin(viewcontroller : UIViewController, loginType: LoginType,completion: ((SocialLoginStatus)->())?){
        
        self.completion  = completion
        self.requestBlock = { [weak self] (status) in
            guard let self = self else { return }
            if !status.status {
                self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
                return
            }
            guard let userData = status.data else {
                self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
                return
            }
            self.checkIsUserRegistred(data: userData)
        }

        switch loginType {
        case .Facebook:
            FBLoginManager.shared.requestForLogin(viewcontroller: viewcontroller, completion: self.requestBlock)
            break
            
        case .Google:
            GoogleLoginManager.shared.requestForLogin(viewcontroller: viewcontroller, completion: self.requestBlock)
            break
            
        case .Apple:
            AppleLoginManager.shared.requestForLogin(viewcontroller: viewcontroller, completion: self.requestBlock)
            break
            
        case .Amazone:
            AmazoneLoginManager.shared.requestForLogin(viewcontroller: viewcontroller, completion: self.requestBlock)
            break
            
        case .Instagram:
            InstagramLoginManager.shared.requestForLogin(viewcontroller: viewcontroller, completion: self.requestBlock)
            break
            
        default: break;
        }
    }
    // Logout
    func requestForLogout(loginType: LoginType) {
        switch loginType {
        case .Facebook:
            FBLoginManager.shared.requestForLogout()
            break
            
        case .Google:
            GoogleLoginManager.shared.requestForLogout()
            break
            
        case .Amazone:
            AmazoneLoginManager.shared.requestForLogout()
            break
            
        case .Instagram:
            InstagramLoginManager.shared.requestForLogout()
            break
            
        case .Normal,.Apple:
            break
        }
    }
    
    func checkIsUserRegistred(data:SocialUser) {
        self.completion?(SocialLoginStatus(status: true, data: data, onProcess: .DirectResponse))
    }
}

// Social User Model
struct SocialUser {
    
    var socialID: String = ""
    var idToken: String = ""
    var loginType : LoginType = .Normal
    var firstName: String = ""
    var lastName: String = ""
    var fullName: String = ""
    var email: String = ""
    var image: String = ""
    var phoneNumber: String = ""
    var authCode: String = ""
    
    init(socialID:String, idToken: String,fName:String,lName:String,email:String,type:LoginType,authCode: String) {
        self.socialID = socialID
        self.firstName = fName
        self.lastName = lName
        self.fullName = fName + " " + lName
        self.email = email
        self.loginType = type
        self.idToken = idToken
        self.authCode = authCode
    }
}
