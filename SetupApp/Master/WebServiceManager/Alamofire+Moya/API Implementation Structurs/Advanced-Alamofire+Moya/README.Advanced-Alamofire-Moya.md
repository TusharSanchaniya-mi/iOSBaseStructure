#  Advanced-Alamofire+Moya

## this folder contains seprate APIManagerMoya using Advanced-Alamofire+Moya.

...
###### Description:
...

* This folder contains common apiManager so user can drag & drop "Advanced-Alamofire+Moya", "Network","Extension" and "Model" folder and start implementation of api part without adding extra code.

* This code support @IOS 13.1 and above so make sure aboute it.

* Here we have achived api call using Advanced+Alamofire+Moya.

````
``` 
###### Example:

* ViewModel for all API Call == GET,POST,PUT,DELETE AND UPLOAD IMAGE.......
---------------------------------------------------------------------------

import Foundation
import UIKit

final class AlamofireMoyaViewModel{
    
    var userList : [User]?
    
    //MARK: - get api call....
    func getUserData(completionHandler:@escaping([User]?, String?)->()){
        
        API.shared.call(router: .users) { dic in
            let userList = ResponseHandler.fetchDataAsArray(res: dic, valueOf: .data)
            let userModelList = userList.map{User(fromDictionary: $0 as! [String : Any])}
            completionHandler(userModelList,nil)
        } failureBlock: { error in
            completionHandler(nil,error)
        }
    }
    
    //MARK: - post api call....
    func createNewUser(param: dictionary, completionHandler:@escaping(String?)->()){
        API.shared.call(router: .create(param: param)) { dic in
            //            let statusCode : Int = ResponseHandler.fetchDataResponse(res: dic, valueOf: .status)
            let msg : String = ResponseHandler.fetchDataAsString(res: dic, valueOf: .message)
            completionHandler(msg)
        } failureBlock: { error in
            completionHandler(error)
        }
    }
    
    //MARK: - put api call....
    func editUser(param: dictionary, id: String, completionHandler:@escaping(String?)->()){
        API.shared.call(router: .update(id: id, param: param)) { dic in
            //            let statusCode : Int = ResponseHandler.fetchDataResponse(res: dic, valueOf: .status)
            let msg : String = ResponseHandler.fetchDataAsString(res: dic, valueOf: .message)
            completionHandler(msg)
        } failureBlock: { error in
            completionHandler(error)
        }
    }
    
    //MARK: - delete api call....
    func deleteUser(id: String, completionHandler:@escaping(String?)->()){
        API.shared.call(router: .delete(id: id)) { dic in
            //            let statusCode : Int = ResponseHandler.fetchDataResponse(res: dic, valueOf: .status)
            let msg : String = ResponseHandler.fetchDataAsString(res: dic, valueOf: .message)
            completionHandler(msg)
        } failureBlock: { error in
            completionHandler(error)
        }
    }
    
    //MARK: - Upload Image api call....
    func uploadImage(param: dictionary, imgData: UploadImageData, completionHandler:@escaping(String?)->()){
        
        API.shared.callUpload(router: .updateProfile(imgData: imgData, param: param)) { progress in
            
        } downloadProgress: { progress in
            
        } successResponse: { dic in
            let msg : String = ResponseHandler.fetchDataAsString(res: dic, valueOf: .message)
            completionHandler(msg)
        } failureBlock: { error in
            completionHandler(error)
        }
    }
}


------------------------------------------------------------------------------------------
* UserViewController
------------------------------------------------------------------------------------------

class UserViewController: UIViewController {

    var viewModel = AlamofireMoyaViewModel()
    var userDataList : [User]?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.getUsers()
    }
}

extension UserViewController{
    
    //Get API Call
    func getUsers(){
        viewModel.getUserData() {[weak self] userList, msg in
            
            guard let self = self else {return}
            
            if userList != nil{
                if let userData = userList{
                    self.userDataList = userData
                }
            }else{
                self.alert(title: "", message: msg)
                return
            }
        }
    }
    
    //Post API Call
    func createNewUser(){
        viewModel.createNewUser(param: [:]) { msg in
            self.alert(title: "", message: msg)
            return
        }
    }
    
    //Put API Call
    func updateUser(){
        viewModel.editUser(param: [:], id: "12345") { msg in
            self.alert(title: "", message: msg)
            return
        }
    }
    
    //Delete API Call
    func deleteUser(){
        viewModel.deleteUser(id: "12345") { msg in
            self.alert(title: "", message: msg)
            return
        }
    }
    
    //Upload image API Call
    func uploadImage(){
        
        let url = URL(string: "https://d1f5hsy4d47upe.cloudfront.net/ac/ac6d5a8d05f5792627a8039a2bddbe79_t.jpeg")!
        let data = try! Data(contentsOf: url)
        let image = UIImage(data: data)!
        
        let imgModel = UploadImageData(paramName: "avatar", name: "name", img: image)
        
        viewModel.uploadImage(param: [:], imgData: imgModel) { msg in
            self.alert(title: "", message: msg)
            return
        }
    }
}


```
````

