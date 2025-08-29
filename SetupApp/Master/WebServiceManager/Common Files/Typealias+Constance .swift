//
//  Typealias + Constance .swift
//

import UIKit

typealias dictionary = [String:Any]
typealias index = String
typealias successResponse = ((dictionary) -> Void)
typealias failureBlock = ((String) -> Void)
typealias successResponseT<T> = ((T) -> Void)


struct AppHeader<T:Codable>: Codable {
    let status: Bool
    let message: String
    let data: T
}

struct UploadFileData {
    var paramName:String
    var name:String
    var file:Data
    var mimeType:String?
}

struct UploadImageData {
    var paramName:String
    var name:String
    var img:UIImage
}

enum HTTPMethods: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}

enum ResponseKey:CustomStringConvertible{
    case data
    case message
    case messageCode
    case status
    case errDescription
    case totalPages
    case currentPage
    case pagination
    case isDisabled
    case huntingLogs
    case custom(key:String)
    
    var description: String{
        switch self {
        case .data: return "data"
        case .message: return "message"
        case .errDescription: return "error_description"
        case .messageCode: return "messageCode"
        case .status :return "success"
        case .totalPages: return "total_pages"
        case .currentPage: return "current_page"
        case .pagination: return "pagination"
        case .huntingLogs: return "hunting_logs"
        case let .custom(key: key): return key
        case .isDisabled: return "is_disabled"
        }
    }
}

