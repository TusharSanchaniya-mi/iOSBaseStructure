//
//  APIRouter.swift
//

import Foundation
import Alamofire

enum APIRouter {
    
    case users
    case create(param:dictionary)
    case update(id: String, param:dictionary)
    case delete(id: String)
    
    //Images....
    case updateProfile(imgData: UploadImageData, param:dictionary)
    
}


extension APIRouter{
    
    var baseURL:String{
        switch self {
//        case .login: return "https://jsonplaceholder.typicode.com/"
        default: return environment.baseURL
        }
    }
    
    var method:HTTPMethod{
        switch self{
        case .users: return .get
        case .update: return .put
        case .delete: return .delete
        default: return .post
        }
    }
    
    var path:String{
        switch self{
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
    
    var encoding:ParameterEncoding{
        switch self {
        default:return URLEncoding.default
        }
    }
    
    var parameters: Parameters? {
        switch self {
        case .users, .delete: return nil
        case let .create(param: param): return param
        case let .update(_, param: param): return param
        case let .updateProfile(_, param: param): return param
            
        }
    }
    
    var formDataParameters:[String:String]? {
        switch self {
//        case let .updateUserImage(_): return nil
        default: return nil
        }
    }
    
    var additionalHeaders: [String:String]? {
        switch self {
        default : return ["Accept":"application/json"]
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

