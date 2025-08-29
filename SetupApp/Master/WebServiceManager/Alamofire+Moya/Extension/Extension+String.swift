//
//  Extension.swift
//

import Foundation

extension String{
    func fileExtensionOnly() -> String {
        let fileExtension = URL(fileURLWithPath: self).pathExtension
        if !fileExtension.isEmpty{
            return fileExtension
        } else {
            return ""
        }
    }
    
    func caseInsensitiveCompare(string: String) -> Bool {
        if (self.caseInsensitiveCompare(string) == .orderedSame) {
            return true
        }
        else{
            return false
        }
    }
}
