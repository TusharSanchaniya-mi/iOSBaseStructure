//
//  ParentNVC.swift
//  Rulr
//
//  Created by mac-00011 on 24/10/19.
//  Copyright © 2019 mac-00011. All rights reserved.
//

import UIKit

class ParentNVC: UINavigationController {
    
    let titleTextAttributes = {
        return [NSAttributedString.Key.font: UIFont.custom(name: .OpenSansSemibold, size: 18), NSAttributedString.Key.foregroundColor: UIColor.white]
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationBar.setBackgroundImage(nil, for: .default)
        self.navigationBar.shadowImage = UIImage()
        // set navigation tint color
        self.navigationBar.tintColor = .red
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        
        // set navigation title
        appearance.titleTextAttributes = titleTextAttributes
        
        // set navagation background
        appearance.backgroundColor = .theme
        
        // set back arrow image
        appearance.setBackIndicatorImage(UIImage(named: "ic_back"), transitionMaskImage: UIImage(named: "ic_back"))
        
        self.navigationBar.standardAppearance = appearance
        self.navigationBar.scrollEdgeAppearance = appearance
    }
    
    open override var prefersStatusBarHidden: Bool {
        return topViewController?.prefersStatusBarHidden ?? false
    }
    
    open override var preferredStatusBarStyle: UIStatusBarStyle {
        return topViewController?.preferredStatusBarStyle ?? .default
    }
}
