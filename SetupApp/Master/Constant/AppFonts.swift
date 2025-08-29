//
//  ApplicationFonts.swift
//  Tomato
//
//  Created by mac-00020 on 03/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation
import UIKit

enum FontName: String {
    case OpenSansLight = "OpenSans-Light"
    case OpenSansRegular = "OpenSans"
    case OpenSansBold = "OpenSans-Bold"
    case OpenSansSemibold = "OpenSans-Semibold"
}

extension UIFont {
   
    class func custom(name:FontName = FontName.OpenSansRegular, size : CGFloat = 15.0) -> UIFont {
        if let font = UIFont(name: name.rawValue, size: size){
            return font
        }
        print("Font Not Found -> \(name.rawValue)")
        return UIFont.systemFont(ofSize: size)
    }
}
