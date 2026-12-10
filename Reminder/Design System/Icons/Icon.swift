//
//  Icon.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

struct Icon {
    struct Name {
        static let arrowLeft = "arrowLeft"
        static let logOut = "logOut"
        static let star = "star"
        static let arrow = "arrow"
        static let plus = "plus"
        static let checkmark = "checkmark"
        static let add = "addRecipe"
        static let trash = "trash"
        static let clock = "clock"
        static let loop = "repeat"
    }
    
    static func image(named name: String, size: CGSize = CGSize(width: 25, height: 25)) -> UIImage? {
        guard let image = UIImage(named: name) else { return nil }
        let renderer = UIGraphicsImageRenderer(size: size)
        let resizedImage = renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: size))
        }
        return resizedImage.withRenderingMode(.alwaysTemplate)
    }
}
