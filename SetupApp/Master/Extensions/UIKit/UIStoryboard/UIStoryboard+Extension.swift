//
//  UIStoryboard+Extension.swift
//  SetupApp
//
//  Created by mac-00020 on 11/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation
import UIKit

extension UIStoryboard {
    func instanceFrom<T:UIViewController>(controller:T.Type) -> T?{
        let indentifier = "\((controller as UIViewController.Type))"
        return self.instantiateViewController(withIdentifier: indentifier) as? T
    }
}
