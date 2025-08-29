//
//  KxSwift.swift
//  ProjectStructure
//
//  Created by mac-0005 on 13/01/2020.
//  Copyright © 2020 mac-0005. All rights reserved.
//

import Foundation

class DataBind<T> {
    
    typealias Observer = (T) -> ()
    var observer: Observer?
    
    var value: T {
        didSet {
            observer?(value)
        }
    }
    
    init(_ v: T) {
        value = v
    }
    
    func bind(_ listner: Observer?) {
        self.observer = listner
    }
    
    func subscribe(_ observer: Observer?) {
        self.observer = observer
        observer?(value)
    }
    
}
