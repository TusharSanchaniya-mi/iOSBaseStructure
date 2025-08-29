//
//  ViewController.swift
//  SetupApp
//
//  Created by mac-00020 on 11/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import UIKit
import AuthenticationServices

class SocialLoginVC: ParentVC {
    
    //MARK: - IBOutlet/Object/Variable Declaration
    @IBOutlet weak var vwApple: UIView!
    
    var appleLogInButton : ASAuthorizationAppleIDButton = {
        let button = ASAuthorizationAppleIDButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        
        button.addTarget(SocialLoginVC.self, action: #selector(signInWithApple), for: .touchUpInside)
           return button
       }()
    
    //MARK: - UIViewController life cycle methods
    override func viewDidLoad() {
        super.viewDidLoad()
        appleLogInButton.widthAnchor.constraint(equalToConstant: self.vwApple.frame.size.width - 17).isActive = true
        appleLogInButton.heightAnchor.constraint(equalToConstant: self.vwApple.frame.size.height).isActive = true
        self.vwApple.addSubview(appleLogInButton)
    }
    
    //MARK: - Memory management methods
    deinit {
        print("### deinit -> \(self.className)")
    }
}

//MARK: - SetupUI
extension SocialLoginVC {
    
    @objc func signInWithApple(){
        firebaseSocialLogin(.Apple)
    }
        
    fileprivate func socialLogin(_ loginType: LoginType) {
        
        SocialLoginManager.shared.requestForLogin(viewcontroller: self, loginType: loginType) { [weak self] object in
            
            guard let _ = self else { return }
            guard object.status else {
                return
            }
            
            switch object.onProcess {
            case .SignUp:
                // Move to Sign Up Screen for register new user
                break
                
            case .Login:
                // Move to Home Screen
                break
                
            case .DirectResponse:
                // Direct response from Social Account without checking user already register or not
                print(object.data ?? "N/A")
                break
                
            case .None: break
            }
        }
    }
    fileprivate func socialLogot(_ loginType: LoginType) {
        SocialLoginManager.shared.requestForLogout(loginType: loginType)
    }
}

//MARK: - Firebase Auth Login
extension SocialLoginVC {
    
    fileprivate func firebaseSocialLogin(_ loginType: FirebaseLoginType) {
        
        FirebaseSocialLoginManager.shared.firebasesSocialLogin(loginType: loginType, viewcontroller: self) { [weak self] userData in
            guard let _ = self else { return }
            
            if userData.error == nil {
                print(userData.data as Any)
            }
        }
    }
    
    fileprivate func firebaseSocialSignOut() {
        FirebaseSocialLoginManager.shared.firebaseSocialSignOut()
    }
}


//MARK: - IBAction / Selector
extension SocialLoginVC {
    
    @IBAction func onFBLogin(_ sender: UIButton) {
        // Social Login
//        socialLogin(.Facebook)
        
        //Social Logout
//        socialLogot(.Facebook)
        
        // Firebase Auth Login
        firebaseSocialLogin(.Facebook)
        
        // Firebase Auth SignOut
//        firebaseSocialLogout()
    }
    
    @IBAction func onGoogleLogin(_ sender: UIButton) {
        // Social Login
        socialLogin(.Google)

        //Social Logout
//        socialLogot(.Google)
//
//        // Firebase Auth Login
//        firebaseSocialLogin(.Google)
//
//        // Firebase Auth SignOut
//        firebaseSocialLogout()
    }
    
    @IBAction func onAppleLogin(_ sender: UIButton) {
//        // Social Login
//        socialLogin(.Apple)
//
//        // Firebase Auth Login
//        firebaseSocialLogin(.Apple)
        
        // Firebase Auth SignOut
//        firebaseSocialSignOut()
    }
    
    @IBAction func onAmazoneLogin(_ sender: UIButton) {
        socialLogin(.Amazone)
    }
    
    @IBAction func onInstagramLogin(_ sender: UIButton) {
        socialLogin(.Instagram)
    }
    
    @IBAction func onDeleteAccount(_ sender: UIButton) {
        FirebaseSocialLoginManager.shared.reauthenticalUser()
    }
}
