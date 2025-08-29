//
//  NetworkLogger.swift
//

import Foundation
import Alamofire

final class NetworkLogger:EventMonitor{
    
    let queue = DispatchQueue(label: "\(Bundle.main.bundleIdentifier ?? "com").networklogger")
    
    func requestDidResume(_ request: Request) {
        queue.async {
            print("***********************")
            print("URL:-" , request.request?.url ?? "")
            print("***********************")
            print("Headers:-")
            for param in request.request?.allHTTPHeaderFields ?? [:]{
                print("\(param.key):\(param.value)")
            }
            print("***********************")
            print("Params:-")
            if let httpBody = request.request.flatMap({ $0.httpBody.map { String(decoding: $0, as: UTF8.self) }}){
                httpBody.components(separatedBy: "&").forEach { str in
                    print(str.replacingOccurrences(of: "=", with: ":"))
                }
            }
            print("***********************")
        }
    }
    
    func request<Value>(_ request: DataRequest, didParseResponse response: DataResponse<Value, AFError>) {
        
        guard let data = response.data else {
            return
        }
        if let json = try? JSONSerialization.jsonObject(with: data, options: .mutableContainers) {
            queue.async {
                print("***********************")
                print("response of ",request.description)
                print(json)
                print("***********************")
            }
        }
    }
}
