//
//  Date+Extension.swift
//  SetupApp
//
//  Created by mac-00020 on 11/12/19.
//  Copyright © 2019 mac-00020. All rights reserved.
//

import Foundation

extension Date {
    func toDate(format: String) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = NSTimeZone.system
        dateFormatter.dateFormat = format
        dateFormatter.locale = Locale.current
        dateFormatter.calendar = Calendar(identifier: .gregorian)
        return dateFormatter.string(from: self)
    }
}
