#  Asynch+Await(Actor+Alamofire)

## this folder contains seprate APIManagerMoya using Asynch+Await(Actor+Alamofire).

...
###### Description:
...

* This folder contains common apiManager so user can drag & drop "Asynch+Await(Actor+Alamofire)", "Network","Extension" and "Model" folder folder and start implementation of api part without adding extra code.

* This code support @IOS 13.1 and above so make sure aboute it.

* Here we have achived api call using Actor(Async+Await+Task)+Moya+Advanced Alamofire.


````
``` 
###### Example:

* ViewModel for all API Call == GET,POST,PUT,DELETE AND UPLOAD IMAGE.......
---------------------------------------------------------------------------

import Foundation

actor ActorViewModel{
    
    func getUserData(completionHandler:@escaping([User]?, String?)->()){
        API.shared.call(router: .users) { dic in
            let userList = ResponseHandler.fetchDataAsArray(res: dic, valueOf: .data)
            let userModelList = userList.map{User(fromDictionary: $0 as! [String : Any])}
            completionHandler(userModelList,nil)
        } failureBlock: { error in
            completionHandler(nil,error)
        }
    }
    
    func createNewUser(param: dictionary, completionHandler:@escaping(String?)->()){
        API.shared.call(router: .users) { dic in
            let msg : String = ResponseHandler.fetchDataAsString(res: dic, valueOf: .message)
            completionHandler(msg)
        } failureBlock: { error in
            completionHandler(error)
        }
    }
    
    func editUser(param: dictionary, id: String, completionHandler:@escaping(String?)->()){
        API.shared.call(router: .users) { dic in
            let msg : String = ResponseHandler.fetchDataAsString(res: dic, valueOf: .message)
            completionHandler(msg)
        } failureBlock: { error in
            completionHandler(error)
        }
    }
    
    func deleteUser(id: String, completionHandler:@escaping(String?)->()){
        API.shared.call(router: .users) { dic in
            let msg : String = ResponseHandler.fetchDataAsString(res: dic, valueOf: .message)
            completionHandler(msg)
        } failureBlock: { error in
            completionHandler(error)
        }
    }
    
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
* AsyncViewController
------------------------------------------------------------------------------------------

import UIKit

class AsyncViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }
}

extension AsyncViewController{
    
    @MainActor
    func showAlert(msg: String){
        self.alert(title: "Alert!", message: msg)
        return
    }
    
    func getUsers(){
        let viewModel = ActorViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "getUser")
        queue.async {
            Task{ [weak self] in
                await viewModel.getUserData(completionHandler: {[weak self] userList, error in
                    guard let self = self else{return}
                    if userList?.count ?? 0 > 0{
                        //Success.....
                    }
                    else{
                        self.showAlert(msg: error ?? "-")
                    }
                })
            }
        }
    }
    
    //Post API Call
    func createNewUser(){
        let viewModel = ActorViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "CreateUser")
        queue.async {
            Task{ [weak self] in
                await viewModel.createNewUser(param: [:],completionHandler:{[weak self] msg in
                    guard let self = self else{return}
                    self.showAlert(msg: msg ?? "-")
                })
            }
        }
    }
    
    //Put API Call
    func updateUser(){
        
        let viewModel = ActorViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "updateUser")
        queue.async {
            Task{ [weak self] in
                await viewModel.editUser(param: [:],id: "123456",completionHandler:{[weak self] msg in
                    guard let self = self else{return}
                    self.showAlert(msg: msg ?? "-")
                })
            }
        }
    }
    
    //Delete API Call
    func deleteUser(){
        
        let viewModel = ActorViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "DeleteUser")
        queue.async {
            Task{ [weak self] in
                await viewModel.deleteUser(id: "123456",completionHandler:{[weak self] msg in
                    guard let self = self else{return}
                    self.showAlert(msg: msg ?? "-")
                })
            }
        }
    }
    
    //Upload image API Call
    func uploadImage(){
        let url = URL(string: "https://d1f5hsy4d47upe.cloudfront.net/ac/ac6d5a8d05f5792627a8039a2bddbe79_t.jpeg")!
        let data = try! Data(contentsOf: url)
        let image = UIImage(data: data)!
        let imgModel = UploadImageData(paramName: "avatar", name: "name", img: image)
        
        let viewModel = ActorViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "UploadPicUser")
        queue.async {
            Task{ [weak self] in
                await viewModel.uploadImage(param: [:],imgData: imgModel,completionHandler:{[weak self] msg in
                    guard let self = self else{return}
                    self.showAlert(msg: msg ?? "-")
                })
            }
        }
    }
}

```
````

