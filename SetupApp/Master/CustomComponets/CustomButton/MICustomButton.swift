//
//  MICustomButton.swift
//  SetupApp
//
//  Created by MI-161 on 14/09/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import UIKit

@IBDesignable
class MICustomButton: UIButton {
    
    // MARK: - Button Style
    
    // Simple Native Button Style
    @IBInspectable var isSimpleButton: Bool = false {
        didSet {
            configureButtonStyle()
        }
    }
    
    // Border Style
    @IBInspectable var borderColorCB: UIColor = .clear {
        didSet {
            layer.borderColor = borderColorCB.cgColor
        }
    }
    
    @IBInspectable var borderWidthCB: CGFloat = 0 {
        didSet {
            layer.borderWidth = borderWidthCB
        }
    }
    
    @IBInspectable var cornerRadiusCB: CGFloat = 0 {
        didSet {
            layer.cornerRadius = cornerRadiusCB
        }
    }
    
    // Shadow Button Style
    @IBInspectable var isShadowButton: Bool = false {
        didSet {
            configureButtonStyle()
        }
    }
    
    // MARK: - Initialization
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }
    
    private func commonInit() {
        configureButtonStyle()
    }
    
    // MARK: - Button Styling
    
    private func configureButtonStyle() {
        if isSimpleButton {
            configureSimpleButtonStyle()
        } else if isShadowButton {
            configureShadowButtonStyle()
        } else {
            // Default button style
            configureDefaultButtonStyle()
        }
    }
    
    private func configureDefaultButtonStyle() {
        layer.cornerRadius = cornerRadiusCB
        layer.borderWidth = borderWidthCB
        layer.borderColor = borderColorCB.cgColor
        layer.shadowOpacity = 0
    }
    
    private func configureSimpleButtonStyle() {
        layer.cornerRadius = cornerRadiusCB
        layer.borderWidth = 0
        layer.shadowOpacity = 0
    }
    
    private func configureShadowButtonStyle() {
        layer.cornerRadius = cornerRadiusCB
        layer.borderWidth = 0
        layer.shadowOpacity = 0.5
        layer.shadowOffset = CGSize(width: 2, height: 2)
        layer.shadowRadius = 4
        layer.shadowColor = UIColor.gray.cgColor
    }
    
    // MARK: - Layout
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.masksToBounds = false
    }
}

