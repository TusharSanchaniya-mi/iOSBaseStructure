//
//  RootClass.swift
//  Model Generated using http://www.jsoncafe.com/ 
//  Created on January 8, 2020

import Foundation

struct APIBaseModel<T,M> : Codable where T : Codable, M : Codable {
    
    let data : T?
    var meta : M?
    
    enum CodingKeys: String, CodingKey {
        case data = "data"
        case meta = "meta"
    } 
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        data = try values.decodeIfPresent(T.self, forKey: .data)
        meta = try values.decodeIfPresent(M.self, forKey: .meta)
        if meta == nil{
            meta = try MDLMeta(from: decoder) as? M//try decoder.container(keyedBy: CodingKeysError.self) as? M//CodingKeysError.self)
        }
    }
    
}

struct APIBaseArrayModel<T,M> : Codable where T : Codable, M : Codable {
    
    let data : [T]?
    var meta : M?
    
    enum CodingKeys: String, CodingKey {
        case data = "data"
        case meta = "meta"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        data = try values.decodeIfPresent([T].self, forKey: .data)
        meta = try values.decodeIfPresent(M.self, forKey: .meta)
        if meta == nil{
            meta = try MDLMeta(from: decoder) as? M//try decoder.container(keyedBy: CodingKeysError.self) as? M//CodingKeysError.self)
        }
    }
    
}
