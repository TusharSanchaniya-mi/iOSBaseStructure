//
//  UIViewController+Extension.swift
//  SetupApp
//
//  Created by mac-00020 on 11/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation
import UIKit

extension UIViewController {
    
    class var storyboardID : String {
        return "\(self)"
    }
    
    static func instantiateFrom(appStoryboard: AppStoryboard<UIViewController>) -> Self? {
        return appStoryboard.viewController(viewControllerClass: self) as? Self
    }
    
    
    func showController(vc:UIViewController,presentationStyle:UIModalPresentationStyle = .fullScreen,transitionStyle:UIModalTransitionStyle = .crossDissolve) {
        let nav = UINavigationController(rootViewController: vc)
        nav.modalPresentationStyle = presentationStyle
        nav.modalTransitionStyle = transitionStyle
        self.present(nav, animated: true, completion: nil)
    }
    
    func getViewControllerFromTabBar<T: UIViewController>(_: T.Type) -> T? {
        let arrCnt = self.tabBarController?.viewControllers ?? []
        for cnt in arrCnt {
            if cnt is UINavigationController {
                let arrObj = (cnt as! UINavigationController).viewControllers
                for obj in arrObj {
                    if obj is T {
                        return obj as? T
                    }
                }
            }
        }
        return nil
    }
    
    func getViewControllerFromNavigation<T: UIViewController>(_: T.Type) -> T? {
        var arrCnt : [UIViewController] = []
        if self is UINavigationController{
            arrCnt = (self as? UINavigationController)?.viewControllers ?? []
        }else{
            arrCnt = self.navigationController?.viewControllers ?? []
        }
        for obj in arrCnt {
            if obj is T {
                return obj as? T
            }
        }
        return nil
    }
    
    func clearNavigationBar() {
        self.navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        self.navigationController?.navigationBar.shadowImage = UIImage()
        self.navigationController?.navigationBar.isTranslucent = true
        self.navigationController?.navigationBar.backgroundColor = .clear
        let attrs: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFontSize
        ]
        self.navigationController?.navigationBar.barTintColor = .white
        self.navigationController?.navigationBar.tintColor = .white
        self.navigationController?.navigationBar.titleTextAttributes = attrs
    }

}
