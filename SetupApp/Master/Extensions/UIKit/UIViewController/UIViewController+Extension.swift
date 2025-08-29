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
    
    func getViewControllerFromTabBar<T: UIViewController>(_ vc: T.Type) -> T? {
        let arrCnt = self.tabBarController?.viewControllers ?? []
        for cnt in arrCnt {
            if cnt is UINavigationController {
                let arrObj = (cnt as! UINavigationController).viewControllers
                for obj in arrObj {
                    if obj.isKind(of: vc.classForCoder()) {
                        return obj as? T
                    }
                }
            }
        }
        return nil
    }
    
    func getViewControllerFromNavigation<T: UIViewController>(_ vc: T.Type) -> T? {
        var arrCnt : [UIViewController] = []
        if self is UINavigationController{
            arrCnt = (self as? UINavigationController)?.viewControllers ?? []
        }else{
            arrCnt = self.navigationController?.viewControllers ?? []
        }
        for obj in arrCnt {
            if obj.isKind(of: vc.classForCoder()) {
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

//MARK: Customize Navigation bar

extension UIViewController {

    open override func awakeAfter(using coder: NSCoder) -> Any? {
        if #available(iOS 14.0, *) {
            navigationItem.backButtonDisplayMode = .minimal
        } else {
            // Fallback on earlier versions
        } // This will help us to remove text from back button
        return super.awakeAfter(using: coder)
    }

    /// Customize Navigation bar
    func customizeNavForModule(tintColor: UIColor = .white,
                               bgColor: UIColor = .white,
                               backImage: UIImage = UIImage(systemName: "chevron.left") ?? UIImage(),
                               withBackButton: Bool = true) {
        guard let navBar = self.navigationController?.navigationBar else { return }
        navBar.setBackgroundImage(nil, for: .default)
        navBar.shadowImage = UIImage()
        navBar.tintColor = tintColor
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = bgColor
        appearance.setBackIndicatorImage(backImage, transitionMaskImage: backImage)
        appearance.titleTextAttributes = [.font: UIFont.systemFont(ofSize: 20, weight: .medium),
                                          .foregroundColor: tintColor]
        navBar.standardAppearance = appearance
        navBar.scrollEdgeAppearance = appearance
        
        if !withBackButton {
            navigationItem.hidesBackButton = true
        }
    }
}
