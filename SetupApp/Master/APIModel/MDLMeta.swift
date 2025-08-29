//
//  Meta.swift
//  Model Generated using http://www.jsoncafe.com/ 
//  Created on January 8, 2020

import Foundation

struct MDLMeta : Codable {
    
    let message : String?
    let code : Int?
    let token : String?
    
    enum CodingKeys: String, CodingKey {
        case message = "message"
        case code = "code"
        case token = "token"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        message = try values.decodeIfPresent(String.self, forKey: .message)
        code = try values.decodeIfPresent(Int.self, forKey: .code)
        token = try values.decodeIfPresent(String.self, forKey: .token)
    }
}

struct MDLMetaPagition : Codable {
    
    let currentPage : Int?
    let from : Int?
    let lastPage : Int?
    let message : String?
    let path : String?
    let perPage : Int?
    let status : Int?
    let to : Int?
    let total : Int?
    
    enum CodingKeys: String, CodingKey {
        case currentPage = "current_page"
        case from = "from"
        case lastPage = "last_page"
        case message = "message"
        case path = "path"
        case perPage = "per_page"
        case status = "status"
        case to = "to"
        case total = "total"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currentPage = try values.decodeIfPresent(Int.self, forKey: .currentPage)
        from = try values.decodeIfPresent(Int.self, forKey: .from)
        lastPage = try values.decodeIfPresent(Int.self, forKey: .lastPage)
        message = try values.decodeIfPresent(String.self, forKey: .message)
        path = try values.decodeIfPresent(String.self, forKey: .path)
        perPage = try values.decodeIfPresent(Int.self, forKey: .perPage)
        status = try values.decodeIfPresent(Int.self, forKey: .status)
        to = try values.decodeIfPresent(Int.self, forKey: .to)
        total = try values.decodeIfPresent(Int.self, forKey: .total)
    }
    
}
