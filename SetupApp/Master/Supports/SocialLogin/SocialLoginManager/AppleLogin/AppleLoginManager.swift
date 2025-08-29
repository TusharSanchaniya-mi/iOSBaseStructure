//
//  AppleLoginManager.swift
//  SetupApp
//
//  Created by mac-00017 on 21/12/21.
//  Copyright © 2021 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import AuthenticationServices


class AppleLoginManager: NSObject {
    
    fileprivate var completion: ((SocialLoginStatus)->())? = nil
    static let shared = AppleLoginManager()
    var viewcontroller : UIViewController?
    var identityToken = ""
    
    private override init(){}
    
    func requestForLogin(viewcontroller : UIViewController, completion: ((SocialLoginStatus)->())?){
        
        self.viewcontroller = viewcontroller
        self.completion = completion
        
        let request = ASAuthorizationAppleIDProvider().createRequest()
        request.requestedScopes = [.fullName, .email]
        
        let controller = ASAuthorizationController(authorizationRequests: [request])
        
        controller.delegate = self
        controller.presentationContextProvider = self
        
        controller.performRequests()
    }
}
extension AppleLoginManager:ASAuthorizationControllerDelegate,ASAuthorizationControllerPresentationContextProviding {
    
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return UIApplication.window!
    }
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        switch authorization.credential {
        case let appleIDCredential as ASAuthorizationAppleIDCredential:
        
            guard let identityAuthCode = appleIDCredential.authorizationCode else {
                return
            }
            
            let userApple = SocialUser(
                socialID: appleIDCredential.user,
                idToken: String(data: appleIDCredential.identityToken ?? Data(), encoding: .utf8) ?? "",
                fName: appleIDCredential.fullName?.givenName ?? "",
                lName: appleIDCredential.fullName?.familyName ?? "",
                email: appleIDCredential.email ?? "",
                type: .Apple,
                authCode: String(data: identityAuthCode, encoding: .utf8) ?? ""
            )
            
            // For the purpose of this demo app, store the `userIdentifier` in the keychain.
            self.saveUserInKeychain(appleIDCredential.user)
            self.completion?(SocialLoginStatus(status: true, data: userApple, onProcess: .DirectResponse))


        default:
            self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
            break
        }
    }
    private func saveUserInKeychain(_ userIdentifier: String) {
        do {
            try KeychainItem(service: Bundle.main.bundleIdentifier!, account: "userIdentifier").saveItem(userIdentifier)
        } catch {
            print("Unable to save userIdentifier to keychain.")
        }
    }
    /// - Tag: did_complete_error
    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
    }
}
