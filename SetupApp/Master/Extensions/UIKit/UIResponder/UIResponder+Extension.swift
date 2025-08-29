//
//  UIResponder+Extension.swift
//  SetupApp
//
//  Created by mac-00020 on 11/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation
import UIKit

extension UIResponder {
    var className: String {
        return String(describing: type(of: self)).components(separatedBy: ".").last ?? ""
    }
}
