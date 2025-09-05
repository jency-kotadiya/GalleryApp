//
//  TabBarVC.swift
//  GalleryApp
//
//  Created by Jency kotadiya on 04/09/25.
//

import Foundation
import UIKit


class TabBarVC: UITabBarController, UITabBarControllerDelegate {
    
    var previousSelectedTabIndex: Int = 0
    var customTabBarView = UIView(frame: .zero)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.delegate = self
        
        let tabAppearance = UITabBarAppearance()
        let itemAppearance = UITabBarItemAppearance()
        let fontAttributes = [
            NSAttributedString.Key.font: UIFont.customFont(ofType: .LatoRegular, withSize: 12)
        ]
        tabAppearance.stackedLayoutAppearance.normal.titleTextAttributes = fontAttributes
        tabAppearance.stackedLayoutAppearance.selected.titleTextAttributes = fontAttributes
        tabAppearance.backgroundColor = .white
        itemAppearance.normal.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: 6)
        itemAppearance.selected.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: 6)
        
        tabAppearance.stackedLayoutAppearance = itemAppearance
        tabAppearance.inlineLayoutAppearance = itemAppearance
        tabAppearance.compactInlineLayoutAppearance = itemAppearance
        tabBar.tintColor = .black
        tabBar.unselectedItemTintColor = .lightGray
        
        
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = tabAppearance
            tabBar.standardAppearance = tabAppearance
        }
        
        self.setupTabs()
    }

    private func setupTabs() {
        
        let homeVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(identifier: "HomeNav") as! UINavigationController
        let homeUnselected = UIImage(named: "home")?.resizeImage(to: CGSize(width: 38, height: 38))
        let homeSelected = UIImage(named: "homeSelected")?.resizeImage(to: CGSize(width: 38, height: 38))
        
        homeVC.tabBarItem = UITabBarItem(
            title: "Home",
            image: homeUnselected?.withRenderingMode(.alwaysOriginal),
            selectedImage: homeSelected?.withRenderingMode(.alwaysOriginal)
        )
        homeVC.tabBarItem.imageInsets = UIEdgeInsets(top: 10, left: 0, bottom: 0, right: 0)
        
        
        
        let profileVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(identifier: "ProfileVC") as! ProfileVC
        let profileUnselected = UIImage(named: "user")?.resizeImage(to: CGSize(width: 38, height: 38))
        let profileSelected = UIImage(named: "userSelected")?.resizeImage(to: CGSize(width: 38, height: 38))
        
        profileVC.tabBarItem = UITabBarItem(
            title: "Profile",
            image: profileUnselected?.withRenderingMode(.alwaysOriginal),
            selectedImage: profileSelected?.withRenderingMode(.alwaysOriginal)
        )
        profileVC.tabBarItem.imageInsets = UIEdgeInsets(top: 10, left: 0, bottom: 0, right: 0)
        

        self.viewControllers = [homeVC, profileVC]
    }
}


extension UIImage {
    func resizeImage(to size: CGSize) -> UIImage {
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        self.draw(in: CGRect(origin: .zero, size: size))
        let resizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return resizedImage ?? self
    }
}
