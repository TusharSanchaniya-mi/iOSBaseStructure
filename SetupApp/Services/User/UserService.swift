//
//  UserService.swift
//  SetupApp
//
//  Created by mac-0005 on 09/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation

// This class will have only api related functions which are related to users and this class will access from respective ViewModel class.
class UserService {
    
    func loginRequest( completion: @escaping ((MDLDog?)-> Void)) {
        
        let login = APIRequest(apiName: .Dog, method: .get)
        
        login.request(model: MDLDog.self) { [weak self] (response, apiResonse) in
            
            guard let _ = self else {
                return
            }
            
            completion(apiResonse)
        }
        
//        login.request { [weak self] (request) in
//
//            guard let self = self else {
//                return
//            }
//
//            response?(request.fullResponse)
//        }
    }
}
