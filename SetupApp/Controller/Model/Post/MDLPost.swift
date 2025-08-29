//
//  MDLPost.swift
//  Model Generated using http://www.jsoncafe.com/ 
//  Created on January 9, 2020

import Foundation

struct MDLPost : Codable {

        let data : [MDLPostData]?
        let links : MDLLink?
        let meta : MDLMetaPagition?

        enum CodingKeys: String, CodingKey {
                case data = "data"
                case links = "links"
                case meta = "meta"
        }
    
        init(from decoder: Decoder) throws {
                let values = try decoder.container(keyedBy: CodingKeys.self)
                data = try values.decodeIfPresent([MDLPostData].self, forKey: .data)
                links = try? values.decodeIfPresent(MDLLink.self, forKey: .links)
                meta = try? values.decodeIfPresent(MDLMetaPagition.self, forKey: .meta)
        }

}
