//
//  ResponseHandler.swift
//  Network

import Foundation

struct ResponseHandler{
    
    private init() { }
    
    static func fetchDataAsDictionary(res: dictionary, valueOf key: ResponseKey) -> [String:Any] {
        if let response = res[key.description] as? [String:Any]{
            //print("Dictionary as a response")
            return response
        }else{
            if res[key.description] as? [Any] != nil{
                print("Response is different: Array as a response")
                
            }
            else if res[key.description] as? String != nil{
                print("Response is different: String as a response")
                return [:]
            }else{
                print("Response is different: Response type not a Dictionary nore Array or String")
                return [:]
            }
            return [:]
        }
    }
    
    static func fetchDataAsArray(res: dictionary, valueOf key: ResponseKey) -> [Any] {
        if let response = res[key.description] as? [Any]{
            //print("Array as a response")
            return response
        }
        else{
            if res[key.description] as? [String:Any] != nil{
                print("Response is different: Dictionary as a response")
                return []
            }
            else if res[key.description] as? String != nil{
                print("Response is different: String as a response")
                return []
            }else{
                print("Response is different: Response type not a Dictionary nore Array or String")
                return []
            }
        }
    }
    
    static func fetchDataAsString(res: dictionary, valueOf key: ResponseKey) -> String {
        if let response = res[key.description] as? String{
            //print("String as a response")
            return response
        }
        else{
            if res[key.description] as? [Any] != nil{
                print("Response is different: Array as a response")
                return ""
            }
            else if res[key.description] as? [String:Any] != nil{
                print("Response is different: Dictionary as a response")
                return ""
            }else{
                print("Response is different: Response type not a Dictionary nore Array or String")
                return ""
            }
        }
    }
    
    static func fetchDataResponse<T>(res: dictionary, valueOf key: ResponseKey) -> T? {
        if let response = res[key.description] as? T{
            //print("String as a response")
            return response
        }
        else{
            if res[key.description] as? [Any] != nil{
                print("Response is different: Array as a response")
            }
            else if res[key.description] as? [String:Any] != nil{
                print("Response is different: Dictionary as a response")
            }else{
                print("Response is different: Response type not a Dictionary nore Array or String")
            }
            return nil
        }
    }
}
