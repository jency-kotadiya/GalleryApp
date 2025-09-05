//
//  UserDefault.swift
//  GalleryApp
//
//  Created by hyperlink on 05/09/25.
//

import Foundation


import Foundation

extension UserDefaults {
    private enum Keys {
        static let isLogIn = "isLogIn"
        static let googleUser = "googleUser"
    }

    var isLogin: Bool {
        get { object(forKey: Keys.isLogIn) as? Bool ?? false }
        set { set(newValue, forKey: Keys.isLogIn) }
    }
    var userData: GoogleLoginModel? {
        get {
            data(forKey: Keys.googleUser).flatMap {
                try? JSONDecoder().decode(GoogleLoginModel.self, from: $0)
            }
        }
        set {
            newValue == nil ? removeObject(forKey: Keys.googleUser): set(try? JSONEncoder().encode(newValue), forKey: Keys.googleUser)
        }
    }
}
