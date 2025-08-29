#  Asynch+Await+NSURLRequest

## this folder contains seprate APIManager using Asynch+Await+NSURLRequest.

...
###### Description:
...

* This folder contains common apiManager so user can drag & drop "Asynch+Await+NSURLRequest" folder and start implementation of api part without adding extra code.

* This code support @IOS 13.1 and above so make sure aboute it.

* Here we have achived api call using protocol+Generic pattern.

* User can get **UserModel** in **UserDataModel** class.

````
``` 
###### Example:

* ViewModel for all API Call == GET,POST,PUT,DELETE AND UPLOAD IMAGE.......
---------------------------------------------------------------------------

import Foundation

@available(iOS 15.0, *)
actor AsyncAwaitViewModel {
    var apiService = UserServices()
    
    //MARK: - GET USER LIST....
    func getallUsers(completionHandler: ([UserModel]?, String?) -> Void) async {
        let result = await apiService.getAllUsers()
        switch result {
        case .success(let result):
            completionHandler(result,nil)
        case .failure(let error):
            completionHandler(nil,error.localizedDescription)
        }
    }
    
    //MARK: - Post API Call
    func createUsers(param: dictionary, completionHandler: (String?, String?) -> Void) async {
        let result = await apiService.createUser(param: param)
        switch result {
        case .success(let result):
            completionHandler(result,nil)
        case .failure(let error):
            completionHandler(nil,error.localizedDescription)
        }
    }
    
    //MARK: - Put API Call
    func editUsers(id : String, param: dictionary, completionHandler: (String?, String?) -> Void) async {
        let result = await apiService.updateUser(id: id, param: param)
        switch result {
        case .success(let result):
            completionHandler(result,nil)
        case .failure(let error):
            completionHandler(nil,error.localizedDescription)
        }
    }
    
    //MARK: - Delete API Call
    func deletUsers(id : String, completionHandler: (String?, String?) -> Void) async {
        let result = await apiService.deleteUser(id: id)
        switch result {
        case .success(let result):
            completionHandler(result,nil)
        case .failure(let error):
            completionHandler(nil,error.localizedDescription)
        }
    }
    
    //MARK: - Upload image API Call
    func uploadProfileUsers(imgData : UploadImageData, param: dictionary, completionHandler: (String?, String?) -> Void) async {
        let result = await apiService.uploadProfile(imgData: imgData, param: param)
        switch result {
        case .success(let result):
            completionHandler(result,nil)
        case .failure(let error):
            completionHandler(nil,error.localizedDescription)
        }
    }
}

struct UserNewViewModel: Identifiable {
//    let id = UUID()
    let user: UserNew
    
    var title: String {
        return user.title
    }
    
    var completed: String {
        return "\(user.completed)"
    }
    
    var id: Int {
        return user.id
    }
    
    var userId: Int {
        return user.userId
    }
    
    init(_ user: UserNew) {
        self.user = user
    }
}

------------------------------------------------------------------------------------------
* AsyncAwaitViewController
------------------------------------------------------------------------------------------

import UIKit

@available(iOS 15.0, *)
class AsyncAwaitViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        self.getUsers()
    }
}


@available(iOS 15.0, *)
extension AsyncAwaitViewController{
    
    @MainActor
    func showAlert(msg: String){
        self.alert(title: "Alert!", message: msg)
        return
    }
    
    //MARK: - GET USER LIST....
    func getUsers(){
        let viewModel = AsyncAwaitViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "getUser")
        queue.async {
            Task{ [weak self] in
                await viewModel.getallUsers(){[weak self] userList, error in
                    guard let self = self else{return}
                    if userList?.count ?? 0 > 0{
                        //Success.....
                    }
                    else{
                        self.showAlert(msg: error ?? "-")
                    }
                }
            }
        }
    }
    
    //MARK: - CREATE NEW USER....
    func createUser(){
        let viewModel = AsyncAwaitViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "createUser")
        queue.async {
            Task{ [weak self] in
                await viewModel.createUsers(param: [:]){[weak self] msg, error in
                    guard let self = self else{return}
                    if let err = error{
                        self.showAlert(msg: err )
                    }
                    else{
                        self.showAlert(msg: msg ?? "-")
                    }
                }
            }
        }
    }
    
    //MARK: - UPDATE USER....
    func updateUser(){
        let viewModel = AsyncAwaitViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "updateUser")
        queue.async {
            Task{ [weak self] in
                await viewModel.editUsers(id: "12345",param: [:]){[weak self] msg, error in
                    guard let self = self else{return}
                    if let err = error{
                        self.showAlert(msg: err)
                    }
                    else{
                        self.showAlert(msg: msg ?? "-")
                    }
                }
            }
        }
    }
    
    //MARK: - UPLOAD PROFILE ....
    func uploadProfile(){
        
        let url = URL(string: "https://d1f5hsy4d47upe.cloudfront.net/ac/ac6d5a8d05f5792627a8039a2bddbe79_t.jpeg")!
        let data = try! Data(contentsOf: url)
        let image = UIImage(data: data)!
        let imgModel = UploadImageData(paramName: "avatar", name: "name", img: image)
        
        let viewModel = AsyncAwaitViewModel()
        let queue : DispatchQueue = DispatchQueue(label: "uploadProfile")
        queue.async {
            Task{ [weak self] in
                await viewModel.uploadProfileUsers(imgData: imgModel,param: [:]){[weak self] msg, error in
                    guard let self = self else{return}
                    if let err = error{
                        self.showAlert(msg: err)
                    }
                    else{
                        self.showAlert(msg: msg ?? "-")
                    }
                }
            }
        }
    }
}


```
````
