//
//  APIRouterStructure.swift
//

import Foundation
import Alamofire

struct APIRouterStructure:URLRequestConvertible{
    
    let apiRouter:APIRouter
    
    private var header:HTTPHeaders{
        var header:[String:String] = [:]
        if let additionalHeaders = apiRouter.additionalHeaders {
            let additionalHeadersDictionary = additionalHeaders
            additionalHeadersDictionary.forEach { (key, value) in
                header[key] = value
            }
        }
        
        return HTTPHeaders(header)
    }
    
    func asURLRequest() throws -> URLRequest {
        var url = try apiRouter.baseURL.asURL()
        url.appendPathComponent(apiRouter.path)
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = apiRouter.method.rawValue
        urlRequest.timeoutInterval = apiRouter.timeout
        urlRequest.headers = self.header
        urlRequest = try apiRouter.encoding.encode(urlRequest, with: apiRouter.parameters)
        return urlRequest
    }
}
