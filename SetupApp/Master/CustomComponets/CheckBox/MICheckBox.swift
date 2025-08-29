//
//  MICheckBox.swift
//  MICheckBoxSwift
//
//  Created by MI-161 on 04/10/23.
//

import UIKit

@IBDesignable
class MICheckboxButton: UIButton {
    
    var checkboxGroupName = ""
    
    @IBInspectable var isCheckBoxSelected = false {
        didSet{
            setCheckBoxStatus()
        }
    }

    @IBInspectable var unSelectedImage: UIImage? {
        didSet {
            self.setImage(unSelectedImage, for: .normal)
        }
    }

    @IBInspectable var selectedImage: UIImage? {
        didSet {
            self.setImage(selectedImage, for: .selected)
        }
    }

    @IBInspectable var buttonTitle:String = "" {
        didSet{
            self.setTitle(buttonTitle, for: UIControl.State.normal)
        }
    }

    @IBInspectable var buttonTitleColor: UIColor = UIColor.black {
        didSet{
            self.setTitleColor(buttonTitleColor, for: UIControl.State.normal)
        }
    }

    @IBInspectable var pedding: CGFloat = 5.0 {
        didSet{
            self.titleEdgeInsets = UIEdgeInsets(top: 0, left: pedding, bottom: 0, right: 0)
        }
    }
    
    func setCheckBoxStatus() {
        imageView?.contentMode = .scaleAspectFit
        self.setImage(isCheckBoxSelected ? selectedImage : unSelectedImage, for: .normal)
    }
}
