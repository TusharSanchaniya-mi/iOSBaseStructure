//
//  Environment.swift
//

import Foundation

var environment:Environment{
    #if DEBUG
    return .staging
    #else
    return .production
    #endif
}

enum Environment {
    case staging
    case production
    
    var baseURL:String{
        switch self {
        case .staging: return "https://jsonplaceholder.typicode.com/"
        case .production: return "https://jsonplaceholder.typicode.com/"
        }
    }
}
