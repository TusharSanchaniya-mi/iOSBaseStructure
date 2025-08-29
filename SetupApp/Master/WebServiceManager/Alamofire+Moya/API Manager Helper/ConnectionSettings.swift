//
//  ConnectionSettings.swift
//

import UIKit
import Alamofire

final class ConnectionSettings{
    
    static var shared = ConnectionSettings()
    
    var session:Session
    private var networkInterceptor:RequestInterceptor
    private var networkLogger:EventMonitor
    private var networkReachability:NetworkReachability
    
    var configuration: URLSessionConfiguration = {
        let configuration = URLSessionConfiguration.af.default
        configuration.waitsForConnectivity = true
        return configuration
    }()
    
   private init() {
        // default
        self.networkInterceptor = RetryPolicy()
        // logger
        self.networkLogger = NetworkLogger()
        
        session = Session(configuration: configuration,
                          startRequestsImmediately: false,
                          interceptor:self.networkInterceptor,
                          eventMonitors: [self.networkLogger])
        
        self.networkReachability = NetworkReachability()
    }
}






















// also use multiple Interceptor at time
//        self.networkInterceptor = Interceptor(interceptors: [RetryPolicy(),NetworkInterceptor()])
// custom
//        self.networkInterceptor = NetworkInterceptor()
//
//        // for refresh token
//
        // put credential
//                let credential = OAuthCredential(accessToken: "a0",
//                                                 refreshToken: "r0",
//                                                 userID: "u0",
//                                                 expiration: Date(timeIntervalSinceNow: 60 * 60))
//
//                // Create the interceptor
//                let authenticator = OAuthAuthenticator()
//
//                let interceptor = AuthenticationInterceptor(authenticator: authenticator,
//                                                            credential: credential)
//
//        self.networkInterceptor = interceptor
