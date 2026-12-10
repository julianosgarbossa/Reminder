//
//  UIImage + Extension.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

extension UIImage {
    func toJPEGData(compressionQuality: CGFloat = 0.8) -> Data? {
        jpegData(compressionQuality: compressionQuality)
    }
}
