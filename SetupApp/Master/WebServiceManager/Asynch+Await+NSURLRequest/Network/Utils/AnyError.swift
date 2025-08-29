//
//  AnyError.swift
//  CombineNetwork
//
//  Created by Mind on 10/08/23.
//

import Foundation

struct AnyError: Error {

    let error: Error

    init(_ error: Error) {
        self.error = error
    }
}

