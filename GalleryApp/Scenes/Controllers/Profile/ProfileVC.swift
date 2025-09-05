//
//  ProfileVC.swift
//  GalleryApp
//
//  Created by Jency kotadiya on 04/09/25.
//

import UIKit

class ProfileVC: UIViewController {

    //MARK: - Outlet
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var btnLogout: UIButton!
    @IBOutlet weak var imgProfile: UIImageView!
    //------------------------------------------------------
    
    //MARK: - Class Variable
    
    //------------------------------------------------------
    
    //MARK: - Memory Management Method
    
    
    //MARK: - Custom Method
    
    func setUpView() {
        self.applyTheme()
    }
    
    func applyTheme() {
        
        DispatchQueue.main.asyncAfter(deadline:  .now(), execute: {
            self.btnLogout.layer.cornerRadius = self.btnLogout.bounds.size.height/2
        })
        self.btnLogout.backgroundColor = .yellow
        self.btnLogout.titleLabel?.font = UIFont.customFont(ofType: .LatoBold, withSize: 16.0)
        self.btnLogout.imageView?.contentMode = .scaleAspectFit
        self.btnLogout.layer.shadowColor = UIColor.gray.cgColor
        self.btnLogout.layer.shadowOpacity = 0.25
        self.btnLogout.layer.shadowOffset = CGSize(width: 0, height: 4)
        self.btnLogout.layer.shadowRadius = 6
        self.btnLogout.layer.masksToBounds = false
        
        let url =  UserDefaults.standard.userData?.profileImage ?? ""
        self.imgProfile.sd_setImage(with: URL(string: url))
        self.imgProfile.contentMode = .scaleAspectFill
        self.imgProfile.layer.cornerRadius = self.imgProfile.bounds.height/2

    
        self.lblName.text = UserDefaults.standard.userData?.name ?? ""
        self.lblName.font = UIFont.customFont(ofType: .LatoBold , withSize: 25)
        self.lblName.textColor = .black
        
        self.lblEmail.text = UserDefaults.standard.userData?.email ?? ""
        self.lblEmail.font = UIFont.customFont(ofType: .LatoBold , withSize: 14)
        self.lblEmail.textColor = .gray
        
    }
    
    //------------------------------------------------------
    
    //MARK: - Life Cycle Method
    
    
    deinit {
        debugPrint("‼️‼️‼️ deinit : \(self.classForCoder) ‼️‼️‼️")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setUpView()
    }
    
    
    //------------------------------------------------------
    @IBAction func actionLogout(_ sender: Any) {
        
        UserDefaults.standard.removeObject(forKey: "isLogin")
        UserDefaults.standard.removeObject(forKey: "googleUser")
        UserDefaults.standard.isLogin = false
        UserDefaults.standard.userData = GoogleLoginModel(socialId: "", name: "", email: "", profileImage: "")
        
        UIApplication.shared.manageLogin()
        
    }
    
    //------------------------------------------------------
    
    //MARK: - Extension
    
}

