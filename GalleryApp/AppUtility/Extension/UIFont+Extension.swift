//
//  Font+Extension.swift
//  GalleryApp
//
//  Created by hyperlink on 04/09/25.
//


import UIKit

extension UIFont {
    
    enum FontType: String {

        case DsRegular        = "DancingScript-Regular"
        case DsBold           = "DancingScript-Bold"
        case DsMedium         = "DancingScript-Medium"
        case LatoRegular      = "Lato-Regular"
        case LatoBold         = "Lato-Bold"
        case LatoLight        = "Lato-Light"
        
    }
    
    /// Set custom font
    class func customFont(ofType type: FontType, withSize size: CGFloat, enableAspectRatio isRatio: Bool = true) -> UIFont {
        return UIFont(name: type.rawValue, size: isRatio ? size * UIScreen.main.bounds.size.width / 414 : size) ?? UIFont.systemFont(ofSize: size)
    }
}

