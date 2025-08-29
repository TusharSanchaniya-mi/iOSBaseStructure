//
//  URLEndPointa.swift
//  CombineNetwork
//
//  Created by Azhagusundaram Tamil on 11/11/20.
//

import Foundation

enum RequestError: Error {
    case decode
    case invalidURL
    case noResponse
    case unauthorized
    case invalidClientCode
    case unexpectedStatusCode
    case serverError
    case custom(String)

    var customMessage: String {
        switch self {
        case .decode:
            return "Unable to Decode the JSON"
        case .invalidURL:
            return "Invalid URL"
        case .noResponse:
            return "No Response from the server"
        case .unauthorized:
            return "Unauthorized access"
        case .invalidClientCode:
            return "Invalid Client code"
        case .serverError:
            return "Internal server error"
        case .unexpectedStatusCode:
            return "Unexpected Status code"
        case .custom(let error):
            return error
        }
    }
}

enum URLEndPoint {
    case users
    case create(param:dictionary)
    case update(id: String, param:dictionary)
    case delete(id: String)
    
    //Images....
    case updateProfile(imgData: UploadImageData, param:dictionary)
}

extension URLEndPoint{
    
    var baseURL:String{
        switch self {
//        case .create: return "https://dummy.restapiexample.com/api/v1/"
        default: return environment.baseURL
        }
    }
    
    var method:HTTPMethods{
        switch self{
        case .users: return .get
        case .update: return .put
        case .delete: return .delete
        default: return .post
        }
    }
    
    var path: String {
        switch self {
        case .create:
            return "todos"
        case .update(let id, _):
            return "/update/\(id)"
        case .delete(let id):
            return "/delete/\(id)"
        case .users:
            return "todos"//"?nat=us&results=20"
            
        case .updateProfile:
            return ""
        }
    }
    
    var headers: [String: String]? {
        switch self {
        case .updateProfile:
            return ["Content-Type": "multipart/form-data; boundary=example.boundary.\(ProcessInfo.processInfo.globallyUniqueString)",
                "Accept": "application/json"]
            
        default:
            return ["Content-Type": "application/json"]
        }
    }
    
    var parameters: dictionary? {
        switch self {
        case .users, .delete: return nil
        case let .create(param: param): return param
        case let .update(_, param: param): return param
        case let .updateProfile(_, param: param): return param
            
        }
    }
    
    var timeout: TimeInterval {
        switch self {
        default: return 20
        }
    }
    
    var uploadImage:UploadImageData?{
        switch self{
        case let .updateProfile(imgData: imgData, param: _): return imgData
        default: return nil
        }
    }
    
    var uploadImages:[UploadImageData]?{
        switch self{
        default: return nil
        }
    }
    
    var uploadFile:UploadFileData?{
        switch self{
        default: return nil
        }
    }
    
    var uploadFiles:[UploadFileData]?{
        switch self{
        default: return nil
        }
    }
    
    var isLoading:Bool{
        switch self {
        default: return true
        }
    }
    
    var whileLoginDisableUI:Bool{
        switch self{
        default :return true
        }
    }
}
