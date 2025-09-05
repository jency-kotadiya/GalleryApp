//
//  UiApplication+Extension.swift
//  GalleryApp
//
//  Created by hyperlink on 05/09/25.
//

import Foundation
import UIKit


extension UIApplication {
    
    func setLogin() {
        UserDefaults.standard.isLogin = false
        if let window = connectedScenes.compactMap({ $0 as? UIWindowScene }).first?.windows.first,
           let loginVC = UIStoryboard(name: "Main", bundle: nil) .instantiateViewController(identifier: "LoginVC") as? LoginVC {
            window.rootViewController = UINavigationController(rootViewController: loginVC)
            window.makeKeyAndVisible()
        }
    }
    
    func setHome() {
        UserDefaults.standard.isLogin = true
        if let window = connectedScenes.compactMap({ $0 as? UIWindowScene }).first?.windows.first,
           let TabBarVC = UIStoryboard(name: "Main", bundle: nil) .instantiateViewController(identifier: "TabBarVC") as? TabBarVC {
            window.rootViewController = UINavigationController(rootViewController: TabBarVC)
            window.makeKeyAndVisible()
        }
    }
    
    func manageLogin() {
        UserDefaults.standard.isLogin ? setHome() : setLogin()
    }
}
