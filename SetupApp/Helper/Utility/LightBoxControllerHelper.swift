//
//  LightBoxControllerHelper.swift
//  Link4Prof
//
//  Created by mac-00020 on 19/08/19.
//  Copyright © 2019 mac-00019. All rights reserved.
//

import Foundation
import Lightbox

// MARK: - LightBoxControllerHelper
// MARK:-
class LightBoxControllerHelper : NSObject{
    
    class func ConfigureLightBox(){
        
        LightboxConfig.CloseButton.image = UIImage(named: "ic_image_close")
        LightboxConfig.CloseButton.size = CGSize(width: 35, height: 35)
        LightboxConfig.CloseButton.text = ""
        LightboxConfig.PageIndicator.textAttributes = [
            .font: UIFont.systemFont(ofSize: 18),
            .foregroundColor: UIColor.theme,
            .paragraphStyle: {
                let style = NSMutableParagraphStyle()
                style.alignment = .center
                return style
            }()
        ]
    }
    
    func openSingleImage(image:UIImage?,viewController:UIViewController?){
        LightboxConfig.PageIndicator.enabled = false
        guard let img = image else {return}
        let lightboxImage = LightboxImage(image: img)
        let controller = LightboxController(images: [lightboxImage], startIndex: 0)
        controller.dynamicBackground = true
        if #available(iOS 13.0, *){
            controller.isModalInPresentation = true
            controller.modalPresentationStyle = .fullScreen
        }
        viewController?.present(controller, animated: true, completion: nil)
    }
    
    func openSingleVideoFromURL(thumURL:String?,videoURL:String?,viewController:UIViewController?){
        LightboxConfig.PageIndicator.enabled = false
        guard let _videoURL = URL(string: videoURL ?? "")else {return}
        let lightboxImage = LightboxImage(imageURL: URL(string: thumURL ?? "")!, text: "", videoURL: _videoURL)
        let controller = LightboxController(images: [lightboxImage], startIndex: 0)
        controller.dynamicBackground = true
        if #available(iOS 13.0, *){
            controller.isModalInPresentation = true
            controller.modalPresentationStyle = .fullScreen
        }
        viewController?.present(controller, animated: true, completion: nil)
    }
    
    func openSingleImageFromURL(imgURL:String?,viewController:UIViewController?){
        LightboxConfig.PageIndicator.enabled = false
        guard let imgURL = URL(string: imgURL ?? "")else {return}
        let lightboxImage = LightboxImage(imageURL: imgURL)
        let controller = LightboxController(images: [lightboxImage], startIndex: 0)
        controller.dynamicBackground = true
        if #available(iOS 13.0, *){
            controller.isModalInPresentation = true
            controller.modalPresentationStyle = .fullScreen
        }
        viewController?.present(controller, animated: true, completion: nil)
    }
    
    func openMultipleImages(arrGalleryImage:[ImageModel],controller:UIViewController?, selectedIndex:Int = 0){
        
        var arrGallery : [LightboxImage] = []
        for imgInfo in arrGalleryImage{
            
            if let img = UIImage(named: imgInfo.imgName) {
                let lightboxImage = LightboxImage(image: img)
                arrGallery.append(lightboxImage)
            }
        }
        LightboxConfig.PageIndicator.enabled = (arrGallery.count > 1)
        let lightBoxController = LightboxController(images: arrGallery, startIndex: 0)
        lightBoxController.dynamicBackground = true
        lightBoxController.dismissalDelegate = self
        if !arrGallery.isEmpty{
            lightBoxController.goTo(selectedIndex, animated: true)
        }
        if #available(iOS 13.0, *){
            lightBoxController.isModalInPresentation = true
            lightBoxController.modalPresentationStyle = .fullScreen
        }
        controller?.present(lightBoxController, animated: true, completion: nil)
    }
    
    /*func openMultipleImagesWithVideo(arrGalleryImage:[GroupDetailImageModel],controller:UIViewController?, selectedIndex:Int = 0){
        
        var arrGallery : [LightboxImage] = []
        for imgInfo in arrGalleryImage{
            var imgStrURL = imgInfo.image_name ?? ""
            var videoURL : URL?
            if imgInfo.mediaType == .Video{
                imgStrURL = imgInfo.thumbnailImage ?? ""
                videoURL = URL(string: imgInfo.image_name ?? "")
            }
            if let imgURL = URL(string: imgStrURL){
                let lightboxImage = LightboxImage(imageURL: imgURL, text: "", videoURL: videoURL)
                arrGallery.append(lightboxImage)
            }
        }
        LightboxConfig.PageIndicator.enabled = (arrGallery.count > 1)
        let lightBoxController = LightboxController(images: arrGallery, startIndex: 0)
        lightBoxController.dynamicBackground = true
        lightBoxController.dismissalDelegate = self
        if !arrGallery.isEmpty{
            lightBoxController.goTo(selectedIndex, animated: true)
        }
        controller?.present(lightBoxController, animated: true, completion: nil)
    }*/
    
    deinit {
        print("Deinit -> LightBoxControllerHelper")
    }
}

// MARK:- LightboxControllerDismissalDelegate
// MARK:-
extension LightBoxControllerHelper: LightboxControllerDismissalDelegate{
    
    func lightboxControllerWillDismiss(_ controller: LightboxController) {
        LightboxConfig.PageIndicator.enabled = false
    }
}
