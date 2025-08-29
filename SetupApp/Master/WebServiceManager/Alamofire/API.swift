//
//  API.swift
//  Tomato
//
//  Created by mac-00020 on 16/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation
import Alamofire

fileprivate let ApiEnv: APIEnvironment = .live

fileprivate enum APIEnvironment {
    case staging
    case live
}

public var BaseURL: String {
    switch ApiEnv {
    case .staging:
        return "http://192.168.10.102/api/"
    case .live:
        return "https://serverdomain.com/api/"
    }
}

//MARK: API'S LIST
enum APIName {
    
    case Login
    case Register
    case VerifyEmail
    case UserInfo(_ : String)
    case Dog
    case CityList
    case Post
    case Tomato
    case CreateFile
    case SaveGallery
    
    var name: String {
        
        switch self {
        case .Login:
            return "https://run.mocky.io/v3/76208576-c4b0-45ed-a63e-904972294ad0"
            
        case .Register:
            return BaseURL + "signup"
            
        case .VerifyEmail:
            return "https://4180368e.in.ngrok.io/cerofila/backend/partner/v1/verify-email"

            
        case .CityList:
            return "https://4180368e.in.ngrok.io/cerofila/backend/partner/v1/country-list"
            
        case .UserInfo(let userId):
            return BaseURL + "user/" + userId
            
        case .Dog:
            return "https://dog.ceo/api/breeds/image/random"
            
        case .Post:
            return "http://192.168.1.162/sevenchats/backend/api/v1/posts"
            
        case .Tomato:
            return "https://restaurantapi.fastbase.com/api/restaurant/searchrestaurant_keyword"
            
        case .CreateFile:
            return "https://beta.sevenchats.com/api/v1/create-files"
            
        case .SaveGallery :
            return "https://beta.sevenchats.com/api/v1/save-gallery"
        }
    }
}

