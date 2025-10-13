//
//  Constants.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 11/10/2025.
//

import Foundation

enum API {
    static let baseURL: URL? = URL(string: "https://us-central1-server-side-functions.cloudfunctions.net")
}

enum Constants {
    enum Padding {
        static let p2: CGFloat = 2
        static let p4: CGFloat = 4
        static let p8: CGFloat = 8
        static let p12: CGFloat = 12
        static let p16: CGFloat = 16
        static let p24: CGFloat = 24
    }
    
    enum CornreRadius {
        static let r4: CGFloat = 4
        static let r8: CGFloat = 8
    }
    
    enum IconSize {
        static let is20: CGSize = CGSize(width: 20, height: 20)
        static let is24: CGSize = CGSize(width: 24, height: 24)
        static let is32: CGSize = CGSize(width: 32, height: 32)
        static let is40: CGSize = CGSize(width: 40, height: 40)
    }
    
    enum Spacing {
        static let s0: CGFloat = 0
        static let s4: CGFloat = 4
        static let s8: CGFloat = 8
        static let s12: CGFloat = 12
        static let s16: CGFloat = 16
    }
}
