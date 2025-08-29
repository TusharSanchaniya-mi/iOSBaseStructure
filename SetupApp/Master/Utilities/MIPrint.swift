//
//  MIPrint.swift
//  SetupApp
//
//  Created by MI-161 on 04/10/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import Foundation

public func MIPrint<T>(_ message: T, file: String = #file, method: String = #function, line: Int = #line) {
    let message = MIMessage(message, file: file, method: method, line: line)
    Swift.print(message)
}

public func MIMessage<T>(_ message: T, file: String = #file, method: String = #function, line: Int = #line) -> String {
    return "🚩 \((file as NSString).lastPathComponent)：\(line) - \(method) \n\t ✅ \(message)"
}
