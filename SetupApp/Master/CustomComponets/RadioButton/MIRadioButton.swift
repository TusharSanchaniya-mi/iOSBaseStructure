//
//  MIRadioButton.swift
//  CustomButton
//
//  Created by MI-161 on 28/08/23.
//

import UIKit

@IBDesignable
class MIRadioButton: UIButton {
    
    var radioGroupName = ""
    
    @IBInspectable var isRadioSelected = false {
        didSet{
            setRadioButtonStatus()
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

    func setRadioButtonStatus() {
        imageView?.contentMode = .scaleAspectFit
        self.setImage(isRadioSelected ? selectedImage : unSelectedImage, for: .normal)
    }
}
