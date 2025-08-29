//
//  Optional+Extension.swift
//  SetupApp
//
//  Created by mac-00020 on 11/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation

extension Optional where Wrapped == String {
    
    func isEmptyOrNil() -> Bool {
        guard let strongSelf = self else {
            return true
        }
        return strongSelf.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? true : false
    }
}
