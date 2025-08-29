//
//  MIPhoneNumberView.swift
//  MICountryPicker
//
//  Created by MI-161 on 29/08/23.
//

import UIKit

public class MIPhoneNumberView: UIView {

    /// country Code Label
    @IBOutlet weak var countryCodeLabel: UILabel!
    
    /// flag ImageView
    @IBOutlet weak var flagImgView: UIImageView!
    
    /// text View
    @IBOutlet weak var textField: UITextField!

    /// line View
    @IBOutlet weak var lineView: UIView!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        // Common init
        self.commonInit()
        self.setupCountyLabels()
    }
    
    /**
     Initializer
     */
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)

        // Common init
        self.commonInit()
        self.setupCountyLabels()
    }
    
    private func commonInit() {
        
        // Call setup methods
        self.setupXib()
        
    }
    private func setupXib() {
        
        // Create nib
        let nib = UINib(nibName: "MIPhoneNumberView", bundle: Bundle(for: MIPhoneNumberView.self))
        
        // View
        if let view = nib.instantiate(withOwner: self, options: nil).first as? UIView {
            
            // Add subview
            self.addSubview(view)
            
            view.translatesAutoresizingMaskIntoConstraints = false
            
            view.topAnchor.constraint(equalTo: self.topAnchor).isActive = true
            view.bottomAnchor.constraint(equalTo: self.bottomAnchor).isActive = true
            view.leadingAnchor.constraint(equalTo: self.leadingAnchor).isActive = true
            view.trailingAnchor.constraint(equalTo: self.trailingAnchor).isActive = true
        }
    }
    private func setupCountyLabels() {
        setImage(image: UIImage(named: "Countries.bundle/Images/IN", in: Bundle.main, compatibleWith: nil) ?? UIImage())
        countryCodeLabel.text = "+91"
    }
    private func setImage(image:UIImage) {
        
        DispatchQueue.main.async {
            let size: CGSize = CGSize(width: 32, height: 24)
            let flag: UIImage? = image.imageWithSize(size: size, roundedRadius: 3)
            self.flagImgView.image = flag
            self.setNeedsLayout()
            self.layoutIfNeeded()
        }
    }
    @IBAction func onClicked(_ sender: UIButton) {
        let alert = UIAlertController(style: .actionSheet)
        alert.addLocalePicker(type: .currency) { info in
            MIPrint(info)
            self.setImage(image: info?.flag ?? UIImage())
            self.countryCodeLabel.text = info?.phoneCode
        }
        alert.addAction(title: "Cancel", style: .cancel)
        alert.show()
    }
}
