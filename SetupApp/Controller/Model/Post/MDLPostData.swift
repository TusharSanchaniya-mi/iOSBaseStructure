//
//  MDLDatum.swift
//  Model Generated using http://www.jsoncafe.com/ 
//  Created on January 9, 2020

import Foundation

struct MDLPostData : Codable {

        
        let id : Int?
        let userId : Int?
        let firstName :  String?
        let lastName : String?
    
        enum CodingKeys: String, CodingKey {
                
                case id = "id"
                case firstName = "first_name"
                case lastName = "last_name"
                case userId = "user_id"
        }
    
        init(from decoder: Decoder) throws {
                let values = try decoder.container(keyedBy: CodingKeys.self)
                firstName = try values.decodeIfPresent(String.self, forKey: .firstName)
                id = try values.decodeIfPresent(Int.self, forKey: .id)
                lastName = try values.decodeIfPresent(String.self, forKey: .lastName)
                userId = try values.decodeIfPresent(Int.self, forKey: .userId)
        }

}
