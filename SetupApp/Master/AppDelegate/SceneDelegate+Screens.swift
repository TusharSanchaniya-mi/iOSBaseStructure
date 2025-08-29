//
//  SceneDelegate+Screens.swift
//  swiftui_master
//
//  Created by mac-0005 on 23/12/19.
//  Copyright © 2019 mac-0005. All rights reserved.
//

import Foundation
import SwiftUI

/// This class will have only screens related code which are be going to display in the application.
extension SceneDelegate {
    
    func initiateApplicationRoot(windowScene: UIWindowScene) {
        
        let window = UIWindow(windowScene: windowScene)
        window.makeKeyAndVisible()
        self.window = window
        
        initTestController()
    }
    
    private func initTestController() {
        
        
        guard let viewcontroller = HomeVC.instantiateFrom(appStoryboard: .Main) else{
            return
        }
        
        setWindowRootViewController(
            rootVC: UINavigationController(rootViewController: viewcontroller),
            animated: true
        )
    }
    
}

extension SceneDelegate {
    
    private func setWindowRootViewController(rootVC:UIViewController?, animated:Bool, completion: ((Bool) -> Void)? = nil) {
        
        guard rootVC != nil,
            let window = self.window else {
                return
        }
        
        UIView.transition(
            with: window,
            duration: animated ? 0.6 : 0.0,
            options: .transitionCrossDissolve,
            animations: {
                
                let oldState = UIView.areAnimationsEnabled
                UIView.setAnimationsEnabled(false)
                window.rootViewController = rootVC
                UIView.setAnimationsEnabled(oldState)
                
        }) { (finished) in
            
            if let handler = completion {
                handler(true)
            }
        }
    }
}
