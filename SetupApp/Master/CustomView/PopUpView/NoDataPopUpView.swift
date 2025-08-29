//
//  NoDataPopUpView.swift
//  SetupApp
//
//  Created by Harsh on 10/10/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import UIKit

class NoDataPopUpView: UIView {

    static let shared: NoDataPopUpView = {
        
        let view = NoDataPopUpView()
        let noDataPopUpView = view.setUpNoDataPopUpView()
        return noDataPopUpView
    }()
    
    var blockForRemove: (() -> (Void))?
    
    @IBOutlet weak var lblNoData: UILabel!
    @IBOutlet weak var btnOk: UIButton!
    
    func setUpNoDataPopUpView() -> NoDataPopUpView {
        
        let noDataPopUpView: NoDataPopUpView = .initFromNib()
        return noDataPopUpView
    }
}

//MARK:- General Methods
extension NoDataPopUpView {
    
    func showCustomPopup() {
        
        guard let window: UIWindow = UIApplication.shared.windows.first else {
            return
        }
        
        let customPopup = NoDataPopUpView()
        customPopup.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(customPopup)
        
        self.lblNoData.text =  "Opps! , No Data Found"
        self.btnOk.setTitle("OK", for: .normal)
        self.btnOk.addTarget(self, action: #selector(btnOkClicked(_:)), for: .touchUpInside)
        window.addSubview(self)
    }
}

//MARK:- Action Events
extension NoDataPopUpView {
    
    @IBAction func btnOkClicked(_ sender: UIButton) {
        self.removeFromSuperview()
    }
}
