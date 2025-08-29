
//
//  FBLoginManager.swift
//  FBLoginManager
//
//  Created by mac-00020 on 08/01/20.
//  Copyright © 2019 mac-00020. All rights reserved.
//


import Foundation
import UIKit
import FacebookLogin
import FacebookCore

class FBLoginManager: NSObject {
    
    static let shared = FBLoginManager()
    fileprivate var completion: ((SocialLoginStatus)->())? = nil
    var viewcontroller : UIViewController?
    
    private override init(){}
    
    func requestForLogin(viewcontroller : UIViewController, completion: ((SocialLoginStatus)->())?){
        self.viewcontroller = viewcontroller
        self.completion = completion
        login()
    }
    
    fileprivate func login(){
        
        let loginManager = LoginManager()
        loginManager.logIn(permissions: [.email, .publicProfile], viewController: viewcontroller) { [weak self] (loginResult) in
            guard let self = self else { return }
            switch loginResult {
                
            case .cancelled:
                self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
                break
                
            case .failed(_):
                self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
                break
                
            case .success(_ , _ , _):
                
                let parameters: [String: Any] = ["fields": "id, email, first_name, last_name, picture"]
                let graphRequest = GraphRequest(graphPath: "/me", parameters: parameters, tokenString: AccessToken.current?.tokenString, version: Settings.defaultGraphAPIVersion, httpMethod: .get)
                let connection = GraphRequestConnection()
                
                connection.add(graphRequest) { (graphRequestConnection: GraphRequestConnection?, response: Any?, error: Error?) in
                    
                    guard error == nil else {
                        print(error?.localizedDescription ?? "Error!!!")
                        self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
                        return
                    }
                    guard let fields = response as? [String:Any] else {
                        self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
                        return
                    }
                    let socialID = fields["id"] as? String ?? ""
                    let fname = fields["first_name"] as? String ?? ""
                    let lname = fields["last_name"] as? String ?? ""
                    let email = fields["email"] as? String ?? ""
                    let id = fields["id"] as? String ?? ""
                    var image = ""
                    if let picture = fields["picture"] as? [String:Any], let data = picture["data"] as? [String:Any], let imgURL = data["url"] as? String {
                        image = imgURL
                    }
                    var user = SocialUser(socialID: socialID, idToken: id, fName: fname, lName: lname, email: email, type: .Facebook, authCode: "")
                    user.image = image
                    self.completion?(SocialLoginStatus(status: true, data: user, onProcess: .DirectResponse))
                }
                
                connection.start()
            }
        }
    }
    
    func requestForLogout(){
        let loginManager = LoginManager()
        loginManager.logOut()
        print("Facebook logOut successfully")
    }
}


