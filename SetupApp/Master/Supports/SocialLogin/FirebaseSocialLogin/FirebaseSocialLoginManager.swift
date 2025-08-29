//
//  FirebaseSocialLoginManager.swift
//  SetupApp
//
//  Created by MI-161 on 17/08/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import Foundation
import FirebaseCore
import FirebaseAuth
import FacebookLogin
import GoogleSignIn
import AuthenticationServices
import CryptoKit

enum FirebaseLoginType : Int {
    case Facebook
    case Google
    case Apple
}

enum AppleLoginType : Int {
    case login
    case deleteAC
}

struct FirebaseSocialLoginStatus {

    var data : FirebaseSocialUser?
    var error : Error?
    init(data:FirebaseSocialUser?,error:Error?) {
        self.data = data
        self.error = error
    }
}

final class FirebaseSocialLoginManager : NSObject {
   
    fileprivate var currentNonce: String?
    var completion: ((FirebaseSocialLoginStatus)->())? = nil
    static let shared = FirebaseSocialLoginManager()
    var appleLoginType : AppleLoginType = .login
    
    private override init(){}
    
    // Login
    func firebasesSocialLogin(loginType:FirebaseLoginType, viewcontroller : UIViewController, completion: ((FirebaseSocialLoginStatus)->())?){
        
        self.completion = completion
        
        switch loginType {
        case .Apple:
            let nonce = randomNonceString()
            currentNonce = nonce
            let appleIDProvider = ASAuthorizationAppleIDProvider()
            let request = appleIDProvider.createRequest()
            request.requestedScopes = [.fullName, .email]
            request.nonce = sha256(nonce)
            
            let authorizationController = ASAuthorizationController(authorizationRequests: [request])
            authorizationController.delegate = self
            authorizationController.presentationContextProvider = self
            authorizationController.performRequests()
            
            break
        case .Facebook:
            let fbLoginManager = LoginManager()
            fbLoginManager.logIn(permissions: ["public_profile", "email"], viewController: viewcontroller, completion: { result in
                guard let accessToken = AccessToken.current else {
                    print("Failed to get access token")
                    return
                }
                let credential = FacebookAuthProvider.credential(withAccessToken: accessToken.tokenString)
                self.login(credential: credential,loginType:loginType) { userFB, err in
                    self.completion?(FirebaseSocialLoginStatus(data: userFB, error: err))
                }
            })
            break
        case .Google:
            
            guard let clientID = FirebaseApp.app()?.options.clientID else { return }
            GIDSignIn.sharedInstance.configuration = GIDConfiguration(clientID: clientID)
            GIDSignIn.sharedInstance.signIn(withPresenting: viewcontroller) { result, err in
                
                guard let user = result?.user, let idToken = user.idToken?.tokenString else {
                   return
                }
                let credential = GoogleAuthProvider.credential(withIDToken: idToken, accessToken: user.accessToken.tokenString)
                self.login(credential: credential,loginType:loginType) { userGmail, err in
                    self.completion?(FirebaseSocialLoginStatus(data: userGmail, error: err))
                }
            }
            
            break
        }
    }

    func login(credential: AuthCredential, loginType: FirebaseLoginType, completionBlock: @escaping (_ user: FirebaseSocialUser, _ error: Error?) -> Void) {
        Auth.auth().signIn(with: credential, completion: { (result, error) in
            
            
            var user = FirebaseSocialUser(
                socialID: result?.user.uid ?? "",
                idToken: result?.user.refreshToken ?? "",
                fullName: result?.user.displayName ?? "",
                email: result?.user.email ?? "",
                type: loginType
            )
            
            if ((result?.user.photoURL) != nil) {
                user.image = result?.user.photoURL?.absoluteString ?? ""
            }
            completionBlock(user,error)
        })
    }
    
    // Logout
    func firebaseSocialSignOut() {
        SignOut()
    }
    // Delete User
    func firebaseSocialDeleteUser() {
    
        let user = Auth.auth().currentUser
        Task {
            do {
                let auth = getKeychainAuth()
                try await Auth.auth().revokeToken(withAuthorizationCode:auth)
                try await user?.delete()
            } catch {
                print(error)
            }
        }
    }
    
    
    private func randomNonceString(length: Int = 32) -> String {
        precondition(length > 0)
        var randomBytes = [UInt8](repeating: 0, count: length)
        let errorCode = SecRandomCopyBytes(kSecRandomDefault, randomBytes.count, &randomBytes)
        if errorCode != errSecSuccess {
            fatalError("Unable to generate nonce. SecRandomCopyBytes failed with OSStatus \(errorCode)")
        }
        
        let charset: [Character] = Array("0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._")
        
        let nonce = randomBytes.map { byte in
            // Pick a random character from the set, wrapping around if needed.
            charset[Int(byte) % charset.count]
        }
        
        return String(nonce)
    }
    
    private func sha256(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashedData = SHA256.hash(data: inputData)
        let hashString = hashedData.compactMap {
            String(format: "%02x", $0)
        }.joined()
        
        return hashString
    }
    // Logout
    private func SignOut() {
        let firebaseAuth = Auth.auth()
        do {
            try firebaseAuth.signOut()
            print("Social signOut ")
        } catch let signOutError as NSError {
            print(signOutError)
        }
    }
    
    //Re-Authenticate User for delete
    func reauthenticalUser(){
        // Initialize a fresh Apple credential with Firebase.
        let auth = getKeychainAuth()
        let nonce = randomNonceString()
        let credential = OAuthProvider.credential(
          withProviderID: "apple.com",
          idToken: auth,
          rawNonce: nonce
        )
        // Reauthenticate current Apple user with fresh Apple credential.
        Auth.auth().currentUser?.reauthenticate(with: credential) { (authResult, error) in
          guard error != nil else { return }
          
            self.performAppleAccountLink()
        }
    }
    
    private func performAppleAccountLink() {
        appleLoginType = .deleteAC
      do {
        let nonce = try CryptoUtils.randomNonceString()
        currentNonce = nonce
        let appleIDProvider = ASAuthorizationAppleIDProvider()
        let request = appleIDProvider.createRequest()
        request.requestedScopes = [.fullName, .email]
        request.nonce = CryptoUtils.sha256(nonce)

        let authorizationController = ASAuthorizationController(authorizationRequests: [request])
        authorizationController.delegate = self
        authorizationController.presentationContextProvider = self
        authorizationController.performRequests()
          
      } catch {
        // In the unlikely case that nonce generation fails, show error view.
        print(error)
      }
    }
    
    func deleteUserAccountFromFirebase(authCodeString: String){
        if let user = Auth.auth().currentUser{
            Task {
                do {
//                    try await Auth.auth().revokeToken(withAuthorizationCode: authCodeString)
                    try await user.delete()
                } catch {
                    print(error)
                }
            }
        }
    }
}

//MARK: Apple Authorization deleget
extension FirebaseSocialLoginManager : ASAuthorizationControllerDelegate,ASAuthorizationControllerPresentationContextProviding {

    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return UIApplication.window!
    }
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        if let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential {
            guard let nonce = currentNonce else {
                fatalError("Invalid state: A login callback was received, but no login request was sent.")
            }
            guard let appleIDToken = appleIDCredential.identityToken else {
                print("Unable to fetch identity token")
                return
            }
            guard let idTokenString = String(data: appleIDToken, encoding: .utf8) else {
                print("Unable to serialize token string from data: \(appleIDToken.debugDescription)")
                return
            }
            
            guard let appleAuthCode = appleIDCredential.authorizationCode else {
                print("Unable to fetch authorization code")
                return
            }
            
            guard let authCodeString = String(data: appleAuthCode, encoding: .utf8) else {
                print("Unable to serialize auth code string from data: \(appleAuthCode.debugDescription)")
                return
            }
            
            self.saveUserInKeychain(authCodeString)
            
            switch appleLoginType {
            case .login:
                // Initialize a Firebase credential, including the user's full name.
                let credential = OAuthProvider.credential(withProviderID: "apple.com", idToken: idTokenString, rawNonce: nonce)
                
                self.login(credential: credential,loginType:.Apple) { userApple, err in
                    self.completion?(FirebaseSocialLoginStatus(data: userApple, error: err))
                }
                break
            case .deleteAC:
                guard let appleAuthCode = appleIDCredential.authorizationCode else {
                    print("Unable to fetch authorization code")
                    return
                }
                
                guard let authCodeString = String(data: appleAuthCode, encoding: .utf8) else {
                    print("Unable to serialize auth code string from data: \(appleAuthCode.debugDescription)")
                    return
                }
            
                self.deleteUserAccountFromFirebase(authCodeString: authCodeString)

                break
            }
        }
    }
    
    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        // Handle error.
        print("Sign in with Apple errored: \(error)")
    }
    private func saveUserInKeychain(_ authCode: String) {
        do {
            try KeychainItem(service: Bundle.main.bundleIdentifier!, account: "userIdentifier").saveItem(authCode)
        } catch {
            print("Unable to save userIdentifier to keychain.")
        }
    }
    private func getKeychainAuth() -> String {
        do {
            return try KeychainItem(service: Bundle.main.bundleIdentifier!, account: "userIdentifier").readItem()
        } catch {
            print("Unable to save userIdentifier to keychain.")
        }
        return ""
    }
}

// Social Model
struct FirebaseSocialUser {
    
    var socialID: String = ""
    var idToken: String = ""
    var loginType : FirebaseLoginType = .Google
    var fullName: String = ""
    var email: String = ""
    var image: String = ""
    var phoneNumber: String = ""
    
    init(socialID:String, idToken: String,fullName:String,email:String,type:FirebaseLoginType) {
        self.socialID = socialID
        self.fullName = fullName
        self.email = email
        self.loginType = type
        self.idToken = idToken
    }
}
