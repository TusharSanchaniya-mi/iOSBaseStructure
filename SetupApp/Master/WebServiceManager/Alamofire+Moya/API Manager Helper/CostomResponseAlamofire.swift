//
//  CostomResponseAlamofire.swift
//

import Foundation
import Alamofire

final class ResponseDictionary:ResponseSerializer{
    typealias SerializedObject = [String:Any]
    
    func serialize(request: URLRequest?,
                   response: HTTPURLResponse?,
                   data: Data?,
                   error: Error?) throws -> [String : Any] {
                
        let dic = try JSONResponseSerializer().serialize(request: request,
                                                         response: response,
                                                         data: data,
                                                         error: error)
        
        return dic as? [String:Any] ?? [:]
    }
}

extension DataRequest{
    
    func responseDictionary(completionHandler:@escaping((Result<[String:Any],AFError>))->()) -> Self{
        return response(queue: .main, responseSerializer: ResponseDictionary()) { (response) in
            switch response.result{
            case let .success(data):
                completionHandler(.success(data))
            case let .failure(error):
                completionHandler(.failure(error))
            }
        }
    }
}
