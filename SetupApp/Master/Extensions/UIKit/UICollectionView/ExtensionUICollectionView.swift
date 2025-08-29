//
//  ExtensionUICollectionView.swift
//
//  Created by mac-0002 on 05/10/18.
//  Copyright © 2018. All rights reserved.
//

import Foundation
import UIKit

extension UICollectionView {
    
    func enableNoDataView(message: String) {
        
        if let noDataView = NoDataView.viewFromXib as? NoDataView {
            
            noDataView.frame = self.frame
            noDataView.lblMessage.text = message
            
            self.backgroundView = noDataView
        }
    }
    
    func disableNoDataView() {
        
        if self.backgroundView != nil {
            self.backgroundView = nil
        }
    }
}

