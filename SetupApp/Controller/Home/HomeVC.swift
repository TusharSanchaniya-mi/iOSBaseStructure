//
//  HomeVC.swift
//  SetupApp
//
//  Created by mac-00020 on 08/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import AVFoundation

class HomeVC: ParentVC {
    
    //MARK: - IBOutlet/Object/Variable Declaration
    //@IBOutlet weak var txt: UITextField!
    
    //MARK: - UIViewController life cycle methods
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
    //MARK: - Memory management methods
    deinit {
        print("### deinit -> \(self.className)")
    }
}

//MARK: - SetupUI
extension HomeVC {
    fileprivate func setupView() {
        
        print(UIDevice.hasNotch ? "Yes, it has notch" : "Notch not found")
    }
}

//MARK: - IBAction / Selector
extension HomeVC {
    
    @IBAction func onAlert(_ sender: UIButton) {
        
        let msg = "Lorem Ipsum is simply dummy text of the printing and typesetting industry."
        self.alertView(message:msg)
    }
    
    @IBAction func onCameraAndPhotoLibrary(_ sender: UIButton) {
        MediaManager.shared.presentImagePickerController(mediaType: [.photoLibrary("Photo"), .camera("Camera")], commpletion: nil)
    }
    
    @IBAction func onSocialLogin(_ sender: UIButton) {
        
        guard let socialLogin = SocialLoginVC.instantiateFrom(appStoryboard: .Main) else { return }
        self.navigationController?.pushViewController(socialLogin, animated: true)
    }
    
    @IBAction func onAPIExample(_ sender: UIButton) {
        
        guard let apiExample = APIExampleVC.instantiateFrom(appStoryboard: .Main) else { return }
        self.navigationController?.pushViewController(apiExample, animated: true)
    }
    
    @IBAction func onCustomComponets(_ sender: UIButton) {
        guard let customComponets = CustomComponetsVC.instantiateFrom(appStoryboard: .Main) else { return }
        self.navigationController?.pushViewController(customComponets, animated: true)
    }
}
