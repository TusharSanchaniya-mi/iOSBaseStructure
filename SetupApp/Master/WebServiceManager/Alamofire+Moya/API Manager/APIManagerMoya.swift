//
//  API.swift

import Alamofire
import MobileCoreServices
import SDWebImage
import Foundation

class Connectivity {
    class func isConnectedToInternet() -> Bool {
        return NetworkReachabilityManager()?.isReachable ?? false
    }
}

final class API{
    
    static var shared = API()
    
    private init(){}
    
    private  var session: Session = {
        return ConnectionSettings.shared.session
    }()
    
    func call(router:APIRouter,subPath:String = "",
              successResponse:@escaping successResponse,
              failureBlock:@escaping failureBlock){
        
        if router.isLoading{
            AppLoaderMoya.showLoading(disableUI: router.isLoading)
        }
        self.session.request(APIRouterStructure(apiRouter: router))
            .onURLSessionTaskCreation(perform: { (task) in
            })
            .responseDictionary(completionHandler: { (response) in
                let response = self.checkResponse(router: router,
                                                  result: response)
                if response.isSuccess{
                    DispatchQueue.main.async {AppLoaderMoya.hide()}
                    if let dic = response.dic
                    {
                        successResponse(dic)
                    }
                    else
                    {successResponse(response.dic ?? [:])}
                }else{
                    DispatchQueue.main.async {AppLoaderMoya.hide()}
                    failureBlock(response.message ?? "")
                }
            })
            .resume()
    }
    
    func callWithoutCheckingResponse(viewController:UIViewController?,
                                     router:APIRouter,
                                     successResponse:@escaping successResponse,
                                     failureBlock:@escaping failureBlock){
        
        if router.isLoading{
        }
        self.session.request(APIRouterStructure(apiRouter: router))
            .onURLSessionTaskCreation(perform: { (task) in
            })
            .responseDictionary(completionHandler: { (response) in
                
                switch response{
                case .success(let data):
                    successResponse(data)
                case .failure(let error):
                    failureBlock(error.localizedDescription)
                }
            })
            .resume()
    }
    
    func onAPICall<T: Decodable>(viewController:UIViewController?,
                                 router:APIRouter,
                                 successResponse:@escaping successResponseT<T>,
                                 failureBlock:@escaping failureBlock) {
        
        self.session.request(APIRouterStructure(apiRouter: router))
        //            .validate()
            .onURLSessionTaskCreation(perform: { (task) in
                //                self.currentURLSession[router] = task
            }).responseDecodable { (response: DataResponse<PanpaResponse<T>, AFError>) in
                if let panpaResponse = response.value {
                    switch panpaResponse.status {
                    case .success:
                        guard let data = panpaResponse.data else{
                            failureBlock(panpaResponse.message)
                            return
                        }
                        successResponse(data)
                    case .failed:
                        print("API error with message: \(panpaResponse.message)")
                        failureBlock(panpaResponse.message)
                    }
                }
            }
            .resume()
    }
    func callUpload(router:APIRouter,
                    uploadProgress:@escaping ((Progress)-> Void),
                    downloadProgress:@escaping ((Progress)-> Void),
                    successResponse:@escaping successResponse,
                    failureBlock:@escaping failureBlock){
        
        //        _ = DispatchQueue(label: Bundle.main.bundleIdentifier ?? "com.app", qos: .background, attributes: .concurrent)
        
        if router.isLoading{
            AppLoaderMoya.showLoading(disableUI: router.isLoading)
        }
        
        let multipartFormData:MultipartFormData = {
            let multipartFormData = MultipartFormData()
            
            if let param = router.formDataParameters{
                //                print("param:---------------------------")
                for (key, value) in param{
                    multipartFormData.append(value.data(using: .utf8)!, withName: key)
                    
                    //                    print(key,":",value)
                }
                //                print("---------------------------------")
            }
            
            
            if let image = router.uploadImage{
                let imgData = API.getDataFromImage(imageName: image.name,
                                                   postImage: image.img)
                
                let mimeType = self.mimeType(forPathExtension: image.name)
                
                multipartFormData.append(imgData,
                                         withName: image.paramName,
                                         fileName: image.name,
                                         mimeType:mimeType)
            }
            return multipartFormData
        }()
        
        
        self.session.upload(multipartFormData: multipartFormData, with: APIRouterStructure(apiRouter: router))
        //        .validate()
            .onURLSessionTaskCreation(perform: { (task) in
                //                self.currentURLSession[router] = task
            })
            .uploadProgress(closure: uploadProgress)
            .downloadProgress(closure: downloadProgress)
            .responseDictionary(completionHandler: { (response) in
                
                let response = self.checkResponse(router: router,
                                                  result: response)
                if response.isSuccess{
                    DispatchQueue.main.async {AppLoaderMoya.hide()}
                    successResponse(response.dic ?? [:])
                }else{
                    DispatchQueue.main.async {AppLoaderMoya.hide()}
                    failureBlock(response.message ?? "")
                }
            }).resume()
    }
    
    func cancelAllRequests(){
        self.session.cancelAllRequests()
    }
}

//
extension API{
    
    fileprivate static func getDataFromImage(imageName imgNm: String, postImage img:UIImage) -> Data {
        if (imgNm.fileExtensionOnly().caseInsensitiveCompare(string: "png")){
            return img.pngData()!
        }
        else {
            return img.jpegData(compressionQuality: 0.75)! //0.75
            //return img.jpegData(compressionQuality: 1.0)!//UIImageJPEGRepresentation(img, 1.0)!
        }
    }
    fileprivate static func getMimeType(imageName imgNm:String ) -> String{
        return (API.acceptableImageContentTypes.contains("image/\(imgNm.fileExtensionOnly().lowercased())")
                ? "image/\(imgNm.fileExtensionOnly().lowercased())" : "")
    }
    
    private func mimeType(forPathExtension pathExtension: String) -> String {
        if
            let id = UTTypeCreatePreferredIdentifierForTag(kUTTagClassFilenameExtension, pathExtension as CFString, nil)?.takeRetainedValue(),
            let contentType = UTTypeCopyPreferredTagWithClass(id, kUTTagClassMIMEType)?.takeRetainedValue() {
            return contentType as String
        }
        
        return "application/octet-stream"
    }
    
    private static var acceptableImageContentTypes: Set<String> = [
        "image/tiff",
        "image/jpeg",
        "image/jpg",
        "image/gif",
        "image/png",
        "image/ico",
        "image/x-icon",
        "image/bmp",
        "image/x-bmp",
        "image/x-xbitmap",
        "image/x-ms-bmp",
        "image/x-win-bitmap"
    ]
}

extension API{
    private func checkResponse(router:APIRouter,
                               result:Result<[String:Any], AFError>) -> (isSuccess:Bool,
                                                                         dic:dictionary?,
                                                                         message:String?,
                                                                         status:Int?){
        switch result{
        case let .success(response):
            let status = response[ResponseKey.status.description] as? Int
            let message = response[ResponseKey.message.description] as? String
//            let disable = response[ResponseKey.isDisabled.description] as? Bool
            
            guard let statusSuccess = status,
                  statusSuccess == 1 else {
                
                if  message != nil{
                    
                }else{
                    print("Status is false but can't get error message")
                    return (isSuccess: false,
                            dic: nil,
                            message:message,status:status)
                }
                
                return (isSuccess: false,
                        dic:response,
                        message:message,status:status)
            }
            
            return (isSuccess:true,
                    dic:response,
                    message:message,status:status)
            
        case let .failure(error):// internal server error
            let strErr = error.localizedDescription
            if strErr == "The Internet connection appears to be offline." {
                
            }else{
                return (isSuccess: false, dic: nil, message: strErr,status:0)
            }
            return (isSuccess: false, dic: nil, message: strErr,status:0)
        }
    }
}


struct PanpaResponse<T>: Decodable where T: Decodable {
    
    private var statusInt: Int?
    var status: Status {
        if statusInt == 1 || statusInt == 0 {
            return .success
        }
        return .failed
    }
    
    private var messageString: String?
    var message: String {
        if let messageString = messageString {
            return messageString
        } else {
            return "error_generic"
        }
    }
    
    private(set) var data: T?
    
    enum CodingKeys: String, CodingKey {
        case statusInt = "status"
        case messageString = "message"
        case data = "data"
    }
    
    init() {
        self.statusInt = -1
        self.messageString = "error_generic"
        self.data = nil
    }
    
    enum Status {
        case success
        case failed
    }
    
}
