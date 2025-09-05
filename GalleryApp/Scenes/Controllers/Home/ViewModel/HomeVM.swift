//
//  HomeVM.swift
//  GalleryApp
//
//  Created by hyperlink on 04/09/25.
//

import Foundation
import SwiftyJSON


class HomeVM {
    
    //MARK:- Class Variable
    
    var arrModelImage : [ImageModel] = []
    var arrFectchedImage : [GalleryData] = []
    var onImageUpdated: (([ImageModel]) -> Void)?
}

// MARK: Helper Methods
extension HomeVM {
    
    func showDataApiCalling(page : Int = 1) {
        guard let url = URL(string: "https://picsum.photos/v2/list?page=\(page)&limit=10") else { return }
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalAndRemoteCacheData, timeoutInterval: 60.0)
        request.httpMethod = "GET"
        
        let session = URLSession.shared.dataTask(with: request) { data, response, errorMsg in
            
            
            if errorMsg != nil {
                debugPrint("Something went wrong")
                return
                
            }
            if let httpResponse = response as? HTTPURLResponse {
                
                if httpResponse.statusCode == 200 {
                    do {
                        if let dataItem = try JSONSerialization.jsonObject(with: data!, options: .fragmentsAllowed) as? [[String: Any]] {
                            
                            for item in dataItem {
                                let json = JSON(item)
                                self.arrModelImage.append(ImageModel(fromJson: json))
                            }
                            self.onImageUpdated?(self.arrModelImage)
                            DatabaseHelper.shared.setAllImage(gellaryModel: self.arrModelImage)
                            print(self.arrModelImage.count)
                        }
                    } catch {
                        debugPrint("There is an error")
                    }
                    return
                }
            }
            
        }
        session.resume()
    }
    
}

// MARK: Cell methods
extension HomeVM {
    func numberOfCount(_ isNetwork : Bool) -> Int {
        isNetwork ? self.arrModelImage.count : self.arrFectchedImage.count
    }
    
    func cellForRowAtIndexPath(_ index : Int) -> ImageModel {
         self.arrModelImage[index]
    }
    func cellForRowAtIndexPathFetchData(_ index : Int) -> GalleryData {
       self.arrFectchedImage[index]
    }
}

// MARK: Web Services
extension HomeVM {
    
}
