//
//  ApplicationConstants.swift
// 
//
//  Created by mac-0006 on 11/04/19.
//  Copyright © 2019 mac-0006. All rights reserved.
//

import Foundation
import UIKit
 
//MARK:- Common Constant
let CLanguageEnglish           = "en"
 
let CUserDefaults = UserDefaults.standard

let CGCDMainThread = DispatchQueue.main
let CGCDBackgroundThread = DispatchQueue.global(qos: .background)

func print(_ item: @autoclosure () -> Any, separator: String = " ", terminator: String = "\n") {
    #if DEBUG
    Swift.print(item(), separator: separator, terminator: terminator)
    #endif
}

func CLocalize(text: String) -> String {
    return Localization.sharedInstance.localizedString(forKey: text , value: text)
}
