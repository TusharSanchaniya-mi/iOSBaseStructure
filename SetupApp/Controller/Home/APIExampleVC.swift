//
//  APIExample.swift
//  SetupApp
//
//  Created by mac-00020 on 08/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import Alamofire

class APIExampleVC: ParentVC, RadioButtonGroupDelegate {
    
    
    let apiRequest = APIRequest(apiName: .Tomato)
    let userViewModel: UserViewModel = UserViewModel()
    
    //MARK: - IBOutlet/Object/Variable Declaration
    @IBOutlet weak var imgDog: BlurImageView!
    
    @IBOutlet weak var button1: MIRadioButton!
    @IBOutlet weak var button2: MIRadioButton!
    var radioButtonGroup: MIRadioButtonGroup!
    
    //MARK: - UIViewController life cycle methods
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupView()
        
        radioButtonGroup = MIRadioButtonGroup()
        radioButtonGroup.delegate = self
//        button1.isRadioSelected = true
        radioButtonGroup.appendToRadioGroup(radioButtons: [button1,button2])
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if let videoURL = URL(string: "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4") {
            let videoPlayerVC = VideoManagerVC(videoURL: videoURL)
            self.present(videoPlayerVC, animated: true, completion: nil)
        }

    }
    
    func radioButtonClicked(button: MIRadioButton) {
        print(button.titleLabel?.text ?? "")
    }
    
    
    //MARK: - Memory management methods
    deinit {
        print("### deinit -> \(self.className)")
    }
}

//MARK: - SetupUI
extension APIExampleVC {
    
    fileprivate func setupView() {
        requestForLogin()
//        configureViewModel()
    }
    
    func configureViewModel() {
        
        userViewModel.dogInfo.subscribe { [weak self] (dog: MDLDog?) in
            
            guard let self = self,
                let dog = dog else {
                    return
            }
            
            self.imgDog.loadNukeImage(url: dog.message)
        }
    }
    
}


//MARK: - IBAction / Selector
extension APIExampleVC {
    
    @IBAction func onRefresh(_ sender: UIButton) {
        userViewModel.fethData()
    }
}

//MARK: - API's Calling
///// API is just for the smaple of code so the end point and api can not be work but you can check by putting your endpoints and variables

extension APIExampleVC {
    
    func requestForTomato() {
        
        APIManager.shared.headers = [
            "Authorization":"Basic UmVzdGF1cmFudEFwaTpaS084OW05NlFR"
        ]
        apiRequest.params = [
            "keyword":"pizza",
            "city":"",
            "code":"",
            "pageno":"1",
            "pagesize":"2000",
            "sort":"0"
        ]
        
        apiRequest.request { [weak self] (request) in
            guard let _ = self else { return }
            print(request.fullResponse.toJson())
            let strUrl = request.fullResponse["message"] as? String ?? ""
            self?.imgDog.loadNukeImage(url: strUrl)
        }
    }
    
    func requestForDog() {
        
        APIRequest(apiName: .Dog, method: .post).request { [weak self] (request) in
            guard let _ = self else { return }
            print(request.fullResponse.toJson())
            let strUrl = request.fullResponse["message"] as? String ?? ""
            self?.imgDog.loadNukeImage(url: strUrl)
        }
    }
    
    func requestForLogin() {
        
        let body : Json = [
            "email_or_mobile":"ghanshyam@gmail.com",
            "password":"mind@1234",
            "type":1
        ]
        
        print(body.toJson())
        
        APIRequest(apiName: .Login, method: .post).request(model: APIBaseModel<MDLData,MDLMeta>.self) { [weak self] (request, dataModel) in
            guard let _ = self else { return }
            print("### Full Response ->")
            print(request.fullResponse.toJson())
            print("\n### Meta Data ->")
            print(dataModel?.meta?.jsonObject ?? "")
        }
    }
    
    func requestForPost() {
        
        APIRequest(apiName: .Post, method: .post).request(model: MDLPost.self) { [weak self] (request, dataModel) in
            guard let _ = self else { return }
            //guard let arrPost = dataModel?.data else { return }
            print(request.fullResponse.toJson())
        }
    }
    
    func requestForUploadImages() {
        APIManager.shared.headers = [
            "Authorization":"Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImYzNWE2MDJkY2RmNDI4NjlhZjExYjY5NTFlZDE4NWVmNGE3NWVkOGIwNTllZDM3OGQ5OGVlODRlNWNmMDExNDllZjJkYjljMzc4ZmE5MjNlIn0.eyJhdWQiOiIxIiwianRpIjoiZjM1YTYwMmRjZGY0Mjg2OWFmMTFiNjk1MWVkMTg1ZWY0YTc1ZWQ4YjA1OWVkMzc4ZDk4ZWU4NGU1Y2YwMTE0OWVmMmRiOWMzNzhmYTkyM2UiLCJpYXQiOjE1OTEwODkyOTAsIm5iZiI6MTU5MTA4OTI5MCwiZXhwIjoxNjIyNjI1MjkwLCJzdWIiOiIxOCIsInNjb3BlcyI6W119.L8UwVBP8SG5vCvviIh4aGnlsgD98QDRFRC8Mg2jrX1xnlCtd_HTSTMNNwz3h_iMSFUaCh-UOAEjs6PLbaNLnpkxsNYMwU-GCXPvU_plbyC0aHBXeaW2H4hgQ9IwaaiKwqVFzQqgM9Kz1ZOpidzrYbEHT3xAIhfQqcc8ZI9OoFH2Yvs9ASBoRq2fZphRba3KNCblq0tBq6oU-hu7u6kW_wxdD1iMPJlE7EezYWAewBoFqu88S_PIyUiTlP0YMjvZvZc9cohooYFMbGFPhJDSttjLW1n4lrUt-aEkA980zWsmHwchYk2vT0WHqXiNOVtbn-enRYTRhDLjyNB2wZWh7eR4TuS_T4byC6tY_uRKehSygCLxylbYnbrvu5JuR9EelltYK6ShLvCcH6HSiMupX6Ng7TUMj4uAAuAlRq9eB7eN6OseTHc64Y9AViyjx-invSRILiNCowqz4IVu_CSrG1HJsMK4V26WPi50LBgiJTnk1WcQtSQCJRzY5vFfiTgscP3r7RhlSDpiaSWRl_6Jt1mPCeAUdpFpCNMjzLqxWNql7MVPCnr9iH9Y_jQrDPZEH7RtG3kcJ2q7Va3JpkT5L2NauBCLbaKlodNopOsUgSs4KSgfYHStiguIXBAQb1f48ZiB3C_eOBYXMADiCkuEWTZnMYsplsI5Uj9NSYKwB0Ik"
        ]
        let body : Json = [
            "folder_id": 16,
            "file_type":1
        ]
        
        let imageParam : [String :UploadMedia] = [
            "file" : UploadMedia(mediaType: .mimeType(mime: .txt), media: .Url("https://www.w3.org/TR/PNG/iso_8859-1.txt"))
        ]
        
        let uploadImage = APIImageRequest(apiName: .CreateFile, params: body, imageParams: imageParam)
        
        uploadImage.uploadingProgress = { [weak self] (percentage) in
            guard let _ = self else { return }
            print(" Percentage  \(percentage)")
        }
        
        uploadImage.request { [weak self] (request) in
            guard let _ = self else { return }
            if request.status != .success{
                self?.alertView(message: request.message)
            }
            print(request.fullResponse.toJson())
        }
    }
    
    func requestForUploadMultipleImages() {
        
        APIManager.shared.headers = [
            "Authorization":"Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImYzNWE2MDJkY2RmNDI4NjlhZjExYjY5NTFlZDE4NWVmNGE3NWVkOGIwNTllZDM3OGQ5OGVlODRlNWNmMDExNDllZjJkYjljMzc4ZmE5MjNlIn0.eyJhdWQiOiIxIiwianRpIjoiZjM1YTYwMmRjZGY0Mjg2OWFmMTFiNjk1MWVkMTg1ZWY0YTc1ZWQ4YjA1OWVkMzc4ZDk4ZWU4NGU1Y2YwMTE0OWVmMmRiOWMzNzhmYTkyM2UiLCJpYXQiOjE1OTEwODkyOTAsIm5iZiI6MTU5MTA4OTI5MCwiZXhwIjoxNjIyNjI1MjkwLCJzdWIiOiIxOCIsInNjb3BlcyI6W119.L8UwVBP8SG5vCvviIh4aGnlsgD98QDRFRC8Mg2jrX1xnlCtd_HTSTMNNwz3h_iMSFUaCh-UOAEjs6PLbaNLnpkxsNYMwU-GCXPvU_plbyC0aHBXeaW2H4hgQ9IwaaiKwqVFzQqgM9Kz1ZOpidzrYbEHT3xAIhfQqcc8ZI9OoFH2Yvs9ASBoRq2fZphRba3KNCblq0tBq6oU-hu7u6kW_wxdD1iMPJlE7EezYWAewBoFqu88S_PIyUiTlP0YMjvZvZc9cohooYFMbGFPhJDSttjLW1n4lrUt-aEkA980zWsmHwchYk2vT0WHqXiNOVtbn-enRYTRhDLjyNB2wZWh7eR4TuS_T4byC6tY_uRKehSygCLxylbYnbrvu5JuR9EelltYK6ShLvCcH6HSiMupX6Ng7TUMj4uAAuAlRq9eB7eN6OseTHc64Y9AViyjx-invSRILiNCowqz4IVu_CSrG1HJsMK4V26WPi50LBgiJTnk1WcQtSQCJRzY5vFfiTgscP3r7RhlSDpiaSWRl_6Jt1mPCeAUdpFpCNMjzLqxWNql7MVPCnr9iH9Y_jQrDPZEH7RtG3kcJ2q7Va3JpkT5L2NauBCLbaKlodNopOsUgSs4KSgfYHStiguIXBAQb1f48ZiB3C_eOBYXMADiCkuEWTZnMYsplsI5Uj9NSYKwB0Ik"
        ]
        let body : Json = [
            "publish_to": 3,
            "post_type":2,
            "category_id":7
        ]
        
        let imagesParam : [String : [UploadMedia]] = [
            "image" :[
                UploadMedia(mediaType: .mimeType(mime: .png), media: .Image(UIImage(named: "img_4_MB")!))
            ]
        ]
        
        let uploadImage = APIImagesRequest(apiName: .SaveGallery, params: body, imagesParams: imagesParam)
        
        uploadImage.uploadingProgress = { [weak self] (percentage) in
            guard let _ = self else { return }
            print(" Percentage  \(percentage)")
        }
        
        uploadImage.request { [weak self] (request) in
            guard let _ = self else { return }
            if request.status != .success{
                self?.alertView(message: request.message)
            }
            print(request.fullResponse.toJson())
        }
    }
}
