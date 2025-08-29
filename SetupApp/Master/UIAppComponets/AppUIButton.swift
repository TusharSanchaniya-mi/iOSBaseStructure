//
//  AppUIButton.swift
//  Tomato
//
//  Created by mac-00020 on 03/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//


import Foundation
import UIKit

class AppUIButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.setup()
    }
    
    private func setup() {
        
        //titleLabel?.font = UIFont.custom(name: .OpenSansSemibold, size: getAutoDimension(size: 16))
        
        self.backgroundColor = .theme
        setCornerRadius(of: 2.0)
        setTitleColor(.white, for: .normal)
    }
}
