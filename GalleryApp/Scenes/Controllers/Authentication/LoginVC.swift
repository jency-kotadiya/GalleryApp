//
//  LoginVC.swift
//  GalleryApp
//
//  Created by Jency kotadiya on 04/09/25.
//

import UIKit
import GoogleSignIn
import FirebaseCore
import FirebaseAuth

class LoginVC: UIViewController {

    //MARK: - Outlet
    
    @IBOutlet weak var lblPhotoBooth: UILabel!
    @IBOutlet weak var lblSubtitle: UILabel!
    @IBOutlet weak var btnGoogleSignIn: UIButton!
    
    //------------------------------------------------------
    
    //MARK: - Class Variable


    //------------------------------------------------------
    
    //MARK: - Custom Method
    
    func setUpView() {
        self.applyTheme()
    }
    
    func applyTheme() {
        
        DispatchQueue.main.asyncAfter(deadline:  .now(), execute: {
            self.btnGoogleSignIn.layer.cornerRadius = self.btnGoogleSignIn.bounds.size.height/2
        })
        self.btnGoogleSignIn.backgroundColor = .yellow
        self.btnGoogleSignIn.titleLabel?.font = UIFont.customFont(ofType: .LatoBold, withSize: 16.0)
        self.btnGoogleSignIn.imageView?.contentMode = .scaleAspectFit
        self.btnGoogleSignIn.layer.shadowColor = UIColor.gray.cgColor
        self.btnGoogleSignIn.layer.shadowOpacity = 0.25
        self.btnGoogleSignIn.layer.shadowOffset = CGSize(width: 0, height: 4)
        self.btnGoogleSignIn.layer.shadowRadius = 6
        self.btnGoogleSignIn.layer.masksToBounds = false
    
        self.lblPhotoBooth.text = "PhotoBooth"
        self.lblPhotoBooth.font = UIFont.customFont(ofType: .LatoBold , withSize: 25)
        self.lblPhotoBooth.textColor = .black
        
        self.lblSubtitle.text = "Sign in to access your wallpaper"
        self.lblSubtitle.font = UIFont.customFont(ofType: .LatoBold , withSize: 14)
        self.lblSubtitle.textColor = .gray
        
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
    
    //MARK: - Actions
    
    @IBAction func actionGoogleSignin(_ sender: UIButton) {
        guard let clientID = FirebaseApp.app()?.options.clientID else { return }
                
        let config = GIDConfiguration(clientID: clientID)

        GIDSignIn.sharedInstance.configuration = config
                
        GIDSignIn.sharedInstance.signIn(withPresenting: self) { signResult, error in
                    
            if let _ = error {return}
            
            guard let user = signResult?.user else { return }
        
            let profile = user.profile
            
            let googleLoginData = GoogleLoginModel(
                socialId: user.userID ?? "",
                name: profile?.name ?? "",
                email: profile?.email ?? "",
                profileImage: profile?.imageURL(withDimension: 200)?.absoluteString
            )
            print("User Data: \(googleLoginData)")
            
            UserDefaults.standard.isLogin = true
            UserDefaults.standard.userData = googleLoginData
            UIApplication.shared.manageLogin()
        }

       }
    
    //------------------------------------------------------
    
    //MARK: - Extension
    
}

struct GoogleLoginModel : Codable {
    var socialId: String?
    var name: String?
    var email: String?
    var profileImage: String?
    
    init(socialId: String?,name: String?, email: String?, profileImage: String? = nil) {
        self.socialId = socialId
        self.name = name
        self.email = email
        self.profileImage = profileImage
    }
}
