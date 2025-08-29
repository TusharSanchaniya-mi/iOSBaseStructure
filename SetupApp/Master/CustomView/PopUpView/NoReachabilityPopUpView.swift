//
//  NoReachabilityPopUpView.swift
//  SetupApp
//
//  Created by Harsh on 10/10/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import UIKit

class NoReachabilityPopUpView: UIView {

    static let shared: NoReachabilityPopUpView = {
        
        let view = NoReachabilityPopUpView()
        let noReachabilityPopUpView = view.setUpNoReachabilityPopUpView()
        return noReachabilityPopUpView
    }()
    
    var blockForRemove: (() -> (Void))?
    
    @IBOutlet weak var lblNoInternet: UILabel!
    @IBOutlet weak var lblNoInternetDescription: UILabel!
    @IBOutlet weak var btnTryAgain: UIButton!
    
    
    func setUpNoReachabilityPopUpView() -> NoReachabilityPopUpView {
        
        let noReachabilityPopUpView: NoReachabilityPopUpView = .initFromNib()
        return noReachabilityPopUpView
    }
}

//MARK:- General Methods
extension NoReachabilityPopUpView {
    
    func showCustomPopup() {
        
        guard let window: UIWindow = UIApplication.shared.windows.first else {
            return
        }
        
        let customPopup = NoReachabilityPopUpView()
        customPopup.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(customPopup)
        
        self.lblNoInternet.text =  "No Connection"
        self.lblNoInternetDescription.text = "No internet connection. Make sure Wi-Fi or celluler data is turned on, then try again."
        self.btnTryAgain.setTitle("Try Again", for: .normal)
        self.btnTryAgain.addTarget(self, action: #selector(btnTryAgainClicked(_:)), for: .touchUpInside)
        window.addSubview(self)
    }
}

//MARK:- Action Events
extension NoReachabilityPopUpView {
    
    @IBAction func btnTryAgainClicked(_ sender: UIButton) {
        self.removeFromSuperview()
    }
}
