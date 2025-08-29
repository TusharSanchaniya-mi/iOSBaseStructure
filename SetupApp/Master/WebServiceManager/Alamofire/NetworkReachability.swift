//
//  NetworkReachability.swift
//  SetupApp
//
//  Created by mac-00020 on 28/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation
import Alamofire
import UIKit

class NetworkReachability {
    
    static let shared = NetworkReachability()
    
    var reachabilityManager :NetworkReachabilityManager?
    private(set) var vwNoInternet : NoInternetConnectionView! = NoInternetConnectionView.fromNib()
    private(set) var isNetworkReachable = true
    
    private init(){}
    
    init(reachabilityManager:NetworkReachabilityManager? = NetworkReachabilityManager()) {
        self.reachabilityManager = reachabilityManager
        self.startMonitor()
    }
    
    func startMonitor() {
        
        reachabilityManager = NetworkReachabilityManager()
        reachabilityManager?.startListening(onQueue: .main, onUpdatePerforming: {  [weak self] (status) in
            guard let self = self else {return}
            switch(status){
            case .reachable(.cellular):
                self.isNetworkReachable = true
                break
            case .reachable(.ethernetOrWiFi):
                self.isNetworkReachable = true
                break
            default:
                self.isNetworkReachable = false
            }
            self.checkReachability()
        })
    }
    func stop() {
        reachabilityManager?.stopListening()
        reachabilityManager = nil
    }
    
    func checkReachability() {
        
        if self.isNetworkReachable {
            //Internet Available
            guard let vwTop = UIApplication.shared.topMostVC()?.view else {return}
            if vwTop.subviews.contains(self.vwNoInternet){
                self.vwNoInternet.removeFromSuperview()
            }
        } else {
            //Internet Not Available"
            guard let vwTop = UIApplication.shared.topMostVC()?.view else {return}
            if !vwTop.subviews.contains(self.vwNoInternet){
                vwTop.addSubview(self.vwNoInternet)
                vwTop.bringSubviewToFront(self.vwNoInternet)
            }
        }
    }
}

func isConnectedToInternet(showAlert :Bool = false) ->Bool {
    let isConnected = NetworkReachability.shared.isNetworkReachable
    if !isConnected && showAlert{
        UIApplication.shared.topMostVC()?.presentAlertViewWithOneButtonMIV(alertTitle: nil, alertMessage: "No internet connected!!", btnOneTitle: COk, btnOneTapped: nil)
    }
    return isConnected
}
