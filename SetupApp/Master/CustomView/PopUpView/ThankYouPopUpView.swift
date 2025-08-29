//
//  ThankYouPopUpView.swift
//  SetupApp
//
//  Created by Harsh on 09/10/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import UIKit

class ThankYouPopUpView: UIView {

    static let shared: ThankYouPopUpView = {
        
        let view = ThankYouPopUpView()
        let thankYouView = view.setUpThankyouView()
        return thankYouView
    }()
    
    var blockForRemove: (() -> (Void))?
    
    @IBOutlet weak var lblThankYou: UILabel!
    @IBOutlet weak var btnOk: UIButton!
    @IBOutlet weak var lblThankYouDescription: UILabel!
    
    
    func setUpThankyouView() -> ThankYouPopUpView {
        
        let thankYouView: ThankYouPopUpView = .initFromNib()
        return thankYouView
    }
}

//MARK:- General Methods
extension ThankYouPopUpView {
    
    func showCustomPopup() {
        
        guard let window: UIWindow = UIApplication.shared.windows.first else {
            return
        }
        
        let customPopup = ThankYouPopUpView()
        customPopup.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(customPopup)
        
        self.lblThankYou.text =  "Thank You!"
        self.lblThankYouDescription.text = "Thank you for subscribing , we have also sent you email with the details of your oder."
        self.btnOk.setTitle("OK", for: .normal)
        self.btnOk.addTarget(self, action: #selector(btnOkClicked(_:)), for: .touchUpInside)
        window.addSubview(self)
    }
}

//MARK:- Action Events
extension ThankYouPopUpView {
    
    @IBAction func btnOkClicked(_ sender: UIButton) {
        self.removeFromSuperview()
    }
}

