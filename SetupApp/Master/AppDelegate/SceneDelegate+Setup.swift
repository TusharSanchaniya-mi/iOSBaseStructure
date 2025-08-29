//
//  SceneDelegate+Setup.swift
//  swiftui_master
//
//  Created by mac-0005 on 23/12/19.
//  Copyright © 2019 mac-0005. All rights reserved.
//

import Foundation
import IQKeyboardManagerSwift

/// This class will have only functional code like:- Keyboard, PushNotification, Location manager etc.
extension SceneDelegate {
    
    func setup()  {
        self.setupIQKeyboardManager()
    }
}

// MARK: - IQKeyboardManager -
extension SceneDelegate {
    private func setupIQKeyboardManager() {
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.shouldResignOnTouchOutside = true
    }
}
