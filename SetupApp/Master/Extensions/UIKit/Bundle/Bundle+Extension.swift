//
//  Bundle+Extension.swift
//  SetupApp
//
//  Created by mac-0005 on 15/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation

/// While using these below properties, please use if let. If you are not using if let and if this returns nil and when you are trying to unwrapped this value then application will crash.

extension Bundle {
    
    static var MainBundle: Bundle {
        return Bundle.main
    }
    
    static var BundleIdentifier: String? {
        return MainBundle.bundleIdentifier
    }
    
    static var BundleInfoDictionary: [String: Any]? {
        return MainBundle.infoDictionary
    }
    
    static var VersionNumber: String? {
        return BundleInfoDictionary?.valueForString(key: "CFBundleShortVersionString")
    }
    
    static var BuildNumber: String? {
        return BundleInfoDictionary?.valueForString(key: "CFBundleVersion")
    }
    
    static var ApplicationName: String? {
        return BundleInfoDictionary?.valueForString(key: "CFBundleDisplayName")
    }
    
}
