//
//  APIManer.swift
//

import Foundation

protocol APiManager {
    func callAPIRequest<T: Codable>(endpoint: URLEndPoint, responseModel: T.Type) async -> Result<T, RequestError>
    func uploadAPIRequest<T: Codable>(endpoint: URLEndPoint, responseModel: T.Type) async -> Result<T, RequestError>
}

struct Boundary{
   static var boundary: String  { return "example.boundary.\(ProcessInfo.processInfo.globallyUniqueString)" }
}

extension APiManager {

//    @available(iOS 13.1, *)
    @available(iOS 15.0, *)
    func callAPIRequest<T: Codable>(endpoint: URLEndPoint, responseModel: T.Type) async -> Result<T, RequestError>{
        var urlComponents = URLComponents()
        urlComponents.path = endpoint.baseURL + endpoint.path
        guard let url = urlComponents.url else { return .failure(.invalidURL) }
        
        // Create URLRequest
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.allHTTPHeaderFields = endpoint.headers
        request.timeoutInterval = endpoint.timeout
        if let body = endpoint.parameters {
            request.httpBody = try? JSONSerialization.data(withJSONObject: body, options: [])
        }
        // Get Data from the URLRequest
        do {
            let (data, response) = try await URLSession.shared.data(for: request, delegate: nil)
            guard let response = response as? HTTPURLResponse else {
                return .failure(.noResponse)
            }
            switch response.statusCode {
            case 200...299:
                do {
                    let decodedResponse = try JSONDecoder().decode(responseModel, from: data)
                    return .success(decodedResponse)
                } catch let error {
                    print("Decoder Error:- \(error)")
                    return .failure(.decode)
                }
            case 400:
                return .failure(.invalidClientCode)
            case 401:
                return .failure(.unauthorized)
            case 500..<600:
                return .failure(.serverError)
            default:
                return .failure(.unexpectedStatusCode)
            }
        } catch {
            return .failure(.custom(error.localizedDescription))
        }
    }
    
//    @available(iOS 13.1, *)
    @available(iOS 15.0, *)
    func uploadAPIRequest<T: Codable>(endpoint: URLEndPoint, responseModel: T.Type) async -> Result<T, RequestError> {
        var urlComponents = URLComponents()
        urlComponents.path = endpoint.baseURL + endpoint.path
        guard let url = urlComponents.url else { return .failure(.invalidURL) }
        
        // Create URLRequest
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.allHTTPHeaderFields = endpoint.headers
        request.timeoutInterval = endpoint.timeout

        if let imgStruct = endpoint.uploadImage{
            let imgData = imgStruct.img.jpegData(compressionQuality: 1)!
            let mimeType = imgData.mimeType!
            
            if let param = endpoint.parameters{
                request.httpBody = self.createHttpBody(imageData: imgStruct, mimeType: mimeType, parameters: param)
            }
        }
        
        // Get Data from the URLRequest
        do {
            let (data, response) = try await URLSession.shared.data(for: request, delegate: nil)
            guard let response = response as? HTTPURLResponse else {
                return .failure(.noResponse)
            }
            switch response.statusCode {
            case 200...299:
                do {
                    let decodedResponse = try JSONDecoder().decode(responseModel, from: data)
                    return .success(decodedResponse)
                } catch let error {
                    print("Decoder Error:- \(error)")
                    return .failure(.decode)
                }
            case 400:
                return .failure(.invalidClientCode)
            case 401:
                return .failure(.unauthorized)
            case 500..<600:
                return .failure(.serverError)
            default:
                return .failure(.unexpectedStatusCode)
            }
        } catch {
            return .failure(.custom(error.localizedDescription))
        }
    }
    
    func createHttpBody(imageData: UploadImageData, mimeType: String, parameters: dictionary) -> Data {
        var postContent = "--\(Boundary.boundary)\r\n"
        _ = "\(UUID().uuidString).jpeg"
        postContent += "Content-Disposition: form-data; name=\"\(imageData.paramName)\"; filename=\"\(imageData.name)\"\r\n"
        postContent += "Content-Type: \(mimeType)\r\n\r\n"
        
        var data = Data()
        let imageData = imageData.img.jpegData(compressionQuality: 1)!
        guard let postData = postContent.data(using: .utf8) else { return data }
        data.append(postData)
        data.append(imageData)
        
        //        if let parameters != nil {
        var content = ""
        parameters.forEach {
            content += "\r\n--\(Boundary.boundary)\r\n"
            content += "Content-Disposition: form-data; name=\"\($0.key)\"\r\n\r\n"
            content += "\($0.value)"
        }
        if let postData = content.data(using: .utf8) { data.append(postData) }
        //        }
        
        guard let endData = "\r\n--\(Boundary.boundary)--\r\n".data(using: .utf8) else { return data }
        data.append(endData)
        return data
    }
}

