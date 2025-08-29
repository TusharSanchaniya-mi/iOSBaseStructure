//
//  UserServices.swift
//  Async+Await+MVVM+SwiftUI
//
//  Created by Mind on 16/08/23.
//

import Foundation

protocol UserServiceable {
    func getAllUsers() async -> Result<[UserModel], RequestError>
    func createUser(param: dictionary) async -> Result<String?, RequestError>
    func updateUser(id: String,param: dictionary) async -> Result<String?, RequestError>
    func deleteUser(id: String) async -> Result<String?, RequestError>
    func uploadProfile(imgData: UploadImageData, param: dictionary) async -> Result<String?, RequestError>
}

@available(iOS 15.0, *)
struct UserServices: APiManager, UserServiceable {

    //MARK: - GET USERS...
   
    func getAllUsers() async -> Result<[UserModel], RequestError> {
        return await callAPIRequest(endpoint: .users, responseModel: [UserModel].self)
    }
    
    func createUser(param: dictionary) async -> Result<String?, RequestError> {
        return await callAPIRequest(endpoint: .create(param: param), responseModel: String?.self)
    }
    
    func updateUser(id: String,param: dictionary) async -> Result<String?, RequestError> {
        return await callAPIRequest(endpoint: .update(id: id, param: param), responseModel: String?.self)
    }
    
    func deleteUser(id: String) async -> Result<String?, RequestError> {
        return await callAPIRequest(endpoint: .delete(id: id), responseModel: String?.self)
    }
    
    func uploadProfile(imgData: UploadImageData, param: dictionary) async -> Result<String?, RequestError> {
        
//        let url = URL(string: "https://d1f5hsy4d47upe.cloudfront.net/ac/ac6d5a8d05f5792627a8039a2bddbe79_t.jpeg")!
//        let data = try! Data(contentsOf: url)
//        let image = UIImage(data: data)!
        
        return await uploadAPIRequest(endpoint: .updateProfile(imgData: imgData, param: param), responseModel: String?.self)
    }
}
