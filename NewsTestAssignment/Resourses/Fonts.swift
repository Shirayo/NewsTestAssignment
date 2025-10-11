//
//  Fonts.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 11/10/2025.
//

import SwiftUI

enum Fonts: String {
    ///here I usually add custom fonts
    ///for this task I added new method systemFont for keeping code clean
    case helveticaNeue = "HelveticaNeue"
    
    static func systemFont(weight: Font.Weight, size: CGFloat) -> Font {
        return .system(size: size, weight: weight)
    }
    
    func font(weight: FontWeight, size: CGFloat) -> Font {
        return Font.custom(self.rawValue + "-" + weight.rawValue, size: size)
    }
    
    func font(size: CGFloat) -> Font {
        return Font.custom(self.rawValue, size: size)
    }
}

enum FontWeight: String {
    case regular = "Regular"
    case medium = "Medium"
    case bold = "Bold"
    case extraBold = "ExtraBold"
}

enum AppFonts {
    
    //MARK: Bold
    static let systemBold17: Font = Fonts.systemFont(weight: .bold, size: 17)
    
    //MARK: Medium
    static let systemMedium15: Font = Fonts.systemFont(weight: .medium, size: 15)
}
