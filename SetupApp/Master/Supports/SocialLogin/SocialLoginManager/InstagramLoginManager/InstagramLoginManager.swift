//
//  InstagramLoginManager.swift
//  SetupApp
//
//  Created by MI-161 on 11/08/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import WebKit

class Constants {
    // Set Constants
    let instagramClientID = "233738176300108"
    let instagramSecret = "f5ce0de4319c3c346e4da3d0f92330d1"
    let redirectURI = "https://www.mindinventory.com/"
    let authorizationEndPoint = "https://api.instagram.com/oauth/authorize/"
    let accessTokenEndPoint = "https://api.instagram.com/oauth/access_token/"
    let scope = "user_profile,user_media"
    let responseType = "code"
}

class InstagramLoginManager: NSObject {
    
    fileprivate var completion: ((SocialLoginStatus)->())? = nil
    static let shared = InstagramLoginManager()
    var viewcontroller : UIViewController?
    var webView: WKWebView!
    
    private override init(){}
    
    // Login
    func requestForLogin(viewcontroller : UIViewController, completion: ((SocialLoginStatus)->())?){
        
        self.viewcontroller = viewcontroller
        self.completion = completion
        
        
        // Set the redirect URL. Adding the percent escape characthers is necessary.
        let redirectURL = Constants().redirectURI.addingPercentEncoding(withAllowedCharacters: CharacterSet.alphanumerics)!
        
        var authorizationURL = "\(Constants().authorizationEndPoint)?"
        authorizationURL += "response_type=\(Constants().responseType)&"
        authorizationURL += "client_id=\(Constants().instagramClientID)&"
        authorizationURL += "redirect_uri=\(redirectURL)&"
        authorizationURL += "scope=\(Constants().scope)"
    
        webView = WKWebView(frame: .zero, configuration: WKWebViewConfiguration())
        webView.navigationDelegate = self
        self.viewcontroller?.view = webView
        
        
        // Create a URL request and load it in the web view.
        let request = URLRequest(url: URL(string: authorizationURL)!)
        webView.load(request)
        
    }
    func getAccessToken(code:String) {
        
        let eCode = code.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        
        let parameters = "code=\(eCode)&client_id=\(Constants().instagramClientID)&redirect_uri=\(Constants().redirectURI)&client_secret=\(Constants().instagramSecret)&grant_type=authorization_code&scope=\(Constants().scope)"

        let postData = parameters.data(using: .utf8)

        var request = URLRequest(url: URL(string: Constants().accessTokenEndPoint)!)
        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.addValue("csrftoken=ASpmi0b7S0RlmcECRjinYmEwuTPOLxiJ; ig_did=2FC8DB40-57F9-417A-BFEC-C3B96EFF199A; ig_nrcb=1; mid=ZNYJ6wAEAAHwmO8y0O4HgoltnanG", forHTTPHeaderField: "Cookie")
        
        request.httpMethod = "POST"
        request.httpBody = postData

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if error == nil {
                guard let data = data else { print(String(describing: error))
                    return
                }
                
                if let responseJson = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    let user =  SocialUser(socialID: responseJson.valueForString(key: "access_token"), idToken: responseJson.valueForString(key: "user_id"), fName: "", lName: "", email: "", type: .Instagram, authCode: "")
                    self.completion?(SocialLoginStatus(status: true, data: user, onProcess: .DirectResponse))
                    DispatchQueue.main.async {
                        self.viewcontroller?.navigationController?.popViewController(animated: true)
                    }
                }
            } else {
                self.completion?(SocialLoginStatus(status: false, data: nil, onProcess: .None))
                DispatchQueue.main.async {
                    self.viewcontroller?.navigationController?.popViewController(animated: true)
                }
            }
            
        }
        task.resume()
    }
    
    // Logout
    func requestForLogout() {
        if let cookies = HTTPCookieStorage.shared.cookies {
            for cookie in cookies {
                if cookie.domain.contains(".instagram.com") {
                    HTTPCookieStorage.shared.deleteCookie(cookie)
                }
            }
        }
    }
}

extension InstagramLoginManager : WKNavigationDelegate {
    
    func webView(_ webView: WKWebView, decidePolicyFor navigationResponse: WKNavigationResponse, decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void) {
            if let response = navigationResponse.response as? HTTPURLResponse {
            
                if response.url?.host == Constants().redirectURI.toURL?.host {
                    if response.url?.absoluteString.range(of: "\(Constants().responseType)") != nil {
                        // Extract the authorization code.
                        let urlParts = response.url?.absoluteString.components(separatedBy: "?")
                        guard let code = urlParts?[1].components(separatedBy: "=")[1] else { return }
                        getAccessToken(code: code)
                    }
                }
            }
            decisionHandler(.allow)
        }
    
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        print(error.localizedDescription)
    }
}
