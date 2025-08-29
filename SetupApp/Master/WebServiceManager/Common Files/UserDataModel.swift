//
//  UserDataModel.swift
//  SetupApp
//
//  Created by Mind on 17/08/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import Foundation

struct UserResults: Decodable,Encodable {
    var users: [UserModel]
    enum CodingKeys: String, CodingKey {
        case users = "results" //data
    }
}

struct UserNewResults: Decodable,Encodable {
    var users: [UserNew]
    enum CodingKeys: String, CodingKey {
        case users = "data" //data
    }
}

struct UserModel: Decodable,Encodable,Identifiable {
    var id = UUID()
    var name: Name
    var email: String
    var phone: String
}

struct Name: Decodable,Encodable {
    var first: String
    var last: String
}

struct UserNew: Decodable,Encodable {
    var userId: Int
    var id: Int
    var title: String
    var completed: Bool
}
