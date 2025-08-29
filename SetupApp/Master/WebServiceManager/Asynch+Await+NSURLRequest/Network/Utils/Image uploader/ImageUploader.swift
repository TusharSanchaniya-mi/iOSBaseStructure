//
//  ImageUploader.swift
//  CombineNetwork
//
//  Created by Mind on 10/08/23.
//

import Foundation
import UIKit


class ImageUploader {

    let uploadImage: UIImage
    let number: Int
    let fieldName = "upload_image"
    let endpointURI: URL = .init(string: "https://example.com/uploadImage")!

    init(uploadImage: UIImage, number: Int) {
        self.uploadImage = uploadImage
        self.number = number
    }
}
