//
//  BlurImageView.swift
//  BlureImageView
//
//  Created by mac-00020 on 04/09/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation
import UIKit
import Nuke

class BlurImageView: UIView {
    
    fileprivate var imgBGBlur : UIImageView?
    fileprivate var vwBlur: VisualEffectView?
    fileprivate var imageView : UIImageView?
    
    var isBlurBackgroundEnable: Bool = true {
        didSet{
            if isBlurBackgroundEnable != oldValue{
                setup()
            }
        }
    }
    var bgColor: UIColor = UIColor(hexString: "DEDDE5"){
        didSet{
            if bgColor != oldValue{
                setup()
            }
        }
    }
    var blurRadius : CGFloat = 7 {
        didSet{
            vwBlur?.tint(.clear, blurRadius: blurRadius)
        }
    }
    
    var image: UIImage?{
        didSet{
            imgBGBlur?.image = image
            imageView?.image = image
            imageView?.layoutIfNeeded()
            self.layoutIfNeeded()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.setup()
    }
    
    deinit {
        print("Deinit -> BlurImageView")
    }
    
    private func setup() {
        
        self.clipsToBounds = true
        
        imgBGBlur?.removeFromSuperview()
        vwBlur?.removeFromSuperview()
        imageView?.removeFromSuperview()
        imgBGBlur = nil
        imageView = nil
        vwBlur = nil
        
        if isBlurBackgroundEnable{
            imgBGBlur = UIImageView()
            imgBGBlur?.contentMode = .scaleToFill
            imgBGBlur?.backgroundColor = .clear
            imgBGBlur?.image = self.image
            self.addSubview(imgBGBlur!)
            imgBGBlur?.fillSuperview()
            
            vwBlur = VisualEffectView(effect: UIBlurEffect(style: .light))
            vwBlur?.backgroundColor = .clear
            self.addSubview(vwBlur!)
            vwBlur?.fillSuperview()
            vwBlur?.tint(.black, blurRadius: blurRadius)
        }else{
            self.backgroundColor = bgColor
        }
        
        imageView = UIImageView()
        imageView?.image = self.image
        imageView?.contentMode = .scaleAspectFit
        imageView?.backgroundColor = .clear
        self.addSubview(imageView!)
        imageView?.translatesAutoresizingMaskIntoConstraints =  false
        
        NSLayoutConstraint.activate([
            imageView!.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            imageView!.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            imageView!.leftAnchor.constraint(greaterThanOrEqualTo: self.leftAnchor),
            imageView!.topAnchor.constraint(greaterThanOrEqualTo: self.topAnchor)
        ])
    }

    func loadNukeImage(url: String?, placeholder: UIImage? = nil, contentMode: UIView.ContentMode = .scaleAspectFill) {
        
        guard let _url  = URL(string: url ?? "") else {
            self.image = placeholder ?? UIImage(named: "image_placeholder")
            return
        }
        
        let options = ImageLoadingOptions(
            placeholder: placeholder ?? UIImage(named: "image_placeholder"),
            transition: ImageLoadingOptions.Transition.fadeIn(duration: 0.2),
            failureImage: placeholder ?? UIImage(named: "image_placeholder"),
            failureImageTransition: ImageLoadingOptions.Transition.fadeIn(duration: 0.2),
            contentModes: .init(success: contentMode, failure: .center, placeholder: .center)
        )
        Nuke.loadImage(with: _url, options: options, into: imageView!, progress: nil) { result in
            self.image = try? result.get().image
        }
    }
}
