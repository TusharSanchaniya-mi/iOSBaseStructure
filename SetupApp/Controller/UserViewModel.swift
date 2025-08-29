//
//  UserViewModel.swift
//  SetupApp
//
//  Created by mac-0005 on 09/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation
import UIKit

/// This class will have all buisness logics which are related to users module and this will access from ViewController class.
final class UserViewModel {
    
    let loginService = LoginService()
    
    private(set) var dogInfo: DataBind<MDLDog?> = DataBind<MDLDog?>(nil)
    
    func fethData() {
        
        UIApplication.showActivityIndicator(message: "Please wait..")
        
        loginService.loginRequest { [weak self] (dog: MDLDog?) in
            
            UIApplication.hideActivityIndicator()
            guard let `self` = self,
                let dog = dog else {
                    return
            }
            self.dogInfo.value = dog
        }
    }
    
}
