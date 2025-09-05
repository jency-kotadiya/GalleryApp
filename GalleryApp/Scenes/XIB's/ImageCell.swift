//
//  ImageCell.swift
//  APIUsingModel
//
//  Created by 2022M30 on 05/04/22.
//

import UIKit
import SwiftyJSON

class ImageCell: UICollectionViewCell {

    //MARK: - Outlets -
    
    @IBOutlet weak var imgGallery: UIImageView!
    
    //--------------------------------------------------------------------------
    
    //MARK: - Custom Variables
    
    
    //--------------------------------------------------------------------------
    
    //MARK: - Custom Methods
    
    func setUpView() {
        self.applyTheme()
    }
    
    func applyTheme() {
    
        self.imgGallery.layer.cornerRadius = 10
        self.imgGallery.backgroundColor = .systemGray6
        
    }
    
    func configCell(_ data: JSON) {
        
    }
    
    //--------------------------------------------------------------------------
    
    //MARK: - Actions
    
    
    //--------------------------------------------------------------------------
    
    //MARK: - LifeCycle Methods
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.setUpView()
    }
    
}

