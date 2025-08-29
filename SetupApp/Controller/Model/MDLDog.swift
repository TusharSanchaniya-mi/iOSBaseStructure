//
//  MDLDog.swift
//  SetupApp
//
//  Created by mac-00020 on 08/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation

struct MDLDog : Codable {
    
    let message : String?
    let status : String?
    
    enum CodingKeys: String, CodingKey {
        case message = "message"
        case status = "status"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        message = try values.decodeIfPresent(String.self, forKey: .message)
        status = try values.decodeIfPresent(String.self, forKey: .status)
    }
}


extension Collection {
    
    func parseResponse<T: Encodable>() -> T? where T: Decodable {
        
        func parseData<T: Encodable,M:Collection>(response:M) -> T? where T: Decodable {
            do {
                return try response.toData().decoded()
            } catch {
                print(error)
                return nil
            }
        }
        return parseData(response: self)
    }
}
