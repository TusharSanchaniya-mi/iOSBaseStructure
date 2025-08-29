//
//  LoginService.swift
//  SetupApp
//
//  Created by mac-0005 on 09/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation

// This class will have only api related functions and this class will access from respective ViewModel class.
class LoginService {
    
    func loginRequest( completion: ((MDLDog?)-> Void)?) {
    
        APIRequest(apiName: .Dog, method: .get, encodingType: .queryString).request(model: MDLDog.self) { [weak self] (response, dog) in
            
            guard let _ = self else {
                return
            }
            
            completion?(dog)
        }
    }
    
    func verifyEmail( completion: ((MDLDog?)-> Void)?) {
       
           APIRequest(apiName: .VerifyEmail, method: .get).request(model: MDLDog.self) { [weak self] (response, dog) in
               
               guard let _ = self else {
                   return
               }
               
               completion?(dog)
           }
       }
    
    
}
