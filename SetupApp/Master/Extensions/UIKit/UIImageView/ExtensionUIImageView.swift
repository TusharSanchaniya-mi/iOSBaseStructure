//
//  ExtensionUIImageView.swift
//
//  Created by mac-0002 on 06/09/17.
//  Copyright © 2017. All rights reserved.
//

import Foundation
import UIKit

extension UIImageView {
    
    func loadGif(name: String, completion:(() -> ())?) {
        
        DispatchQueue.global().async {
            
            if let image = UIImage.gif(name: name, completion: completion) {
                
                CGCDMainThread.async { [weak self] in
                    
                    guard let `self` = self else {
                        return
                    }
                    self.image = image
                }
            }
        }
    }
}
