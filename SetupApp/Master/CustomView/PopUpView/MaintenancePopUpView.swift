//
//  MaintenancePopUpView.swift
//  SetupApp
//
//  Created by Harsh on 10/10/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import UIKit

class MaintenancePopUpView: UIView {

    static let shared: MaintenancePopUpView = {
        
        let view = MaintenancePopUpView()
        let thankYouView = view.setUpMaintenancePopUpView()
        return thankYouView
    }()
    
    var blockForRemove: (() -> (Void))?
    
    @IBOutlet weak var lblMaintenanceDescription: UILabel!
    @IBOutlet weak var btnOk: UIButton!
    
    func setUpMaintenancePopUpView() -> MaintenancePopUpView {
        
        let maintenancePopUpView: MaintenancePopUpView = .initFromNib()
        return maintenancePopUpView
    }
}

//MARK:- General Methods
extension MaintenancePopUpView {
    
    func showCustomPopup() {
        
        guard let window: UIWindow = UIApplication.shared.windows.first else {
            return
        }
        
        let customPopup = MaintenancePopUpView()
        customPopup.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(customPopup)
        
        self.lblMaintenanceDescription.text = "Sorry for the inconvenience. Link4prof is currently down due to some maintenance process going on server. We will be back soon…"
        self.btnOk.setTitle("OK", for: .normal)
        self.btnOk.addTarget(self, action: #selector(btnOkClicked(_:)), for: .touchUpInside)
        window.addSubview(self)
    }
}

//MARK:- Action Events
extension MaintenancePopUpView {
    
    @IBAction func btnOkClicked(_ sender: UIButton) {
        self.removeFromSuperview()
    }
}

extension UIView {
    class func initFromNib<T: UIView>() -> T {
        return Bundle.main.loadNibNamed(String(describing: self), owner: nil, options: nil)?[0] as! T
    }
}
