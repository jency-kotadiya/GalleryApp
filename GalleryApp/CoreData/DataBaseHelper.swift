//
//  DataBaseHelper.swift
//  GalleryApp
//
//  Created by hyperlink on 05/09/25.
//

import Foundation
import UIKit
import CoreData
import SDWebImage

class DatabaseHelper {
    static var shared = DatabaseHelper()
    let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext
    func save(object: [String: Any], completionIsSave: () -> Void) {
        guard let context = self.context else { return }
        guard let id = object["id"] as? String, !id.isEmpty else {
            print("Invalid id, skip save!!!")
            return
        }
        
        let fetchRequest: NSFetchRequest<GalleryData> = GalleryData.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", id)
        
        do {
            let existing = try context.fetch(fetchRequest)
            if existing.isEmpty {
                let images = NSEntityDescription.insertNewObject(forEntityName: "GalleryData", into: context) as! GalleryData
                images.image = object["image"] as? Data
                images.id = id
                
                try context.save()
                completionIsSave()
                print("Data is saved sucessfully!!")
            } else {
                print("Data already exists don't need to save!!")
            }
        } catch {
            print("Failed to save: \(error.localizedDescription)")
        }
    }

    
    func fetchGalleryData() -> [GalleryData] {
        guard let context = self.context else { return [] }
        
        let fetchRequest: NSFetchRequest<GalleryData> = GalleryData.fetchRequest()
        
        do {
            let results = try context.fetch(fetchRequest)
            return results
        } catch {
            print("Failed to fetch GalleryData: \(error.localizedDescription)")
            return []
        }
    }
    
    func downloadImagesSequentially(urls: [ImageModel], completion: @escaping ([(id: String, image: UIImage?)]) -> Void) {
        var results: [(id: String, image: UIImage?)] = []
        
        func downloadNext(index: Int) {
            guard index < urls.count else {
                completion(results)
                return
            }
            
            let model = urls[index]
            
            guard let urlString = model.downloadUrl, let url = URL(string: urlString), !urlString.isEmpty else {
                print("Invalid URL  ---------------- id: \(model.id!)")
                results.append((id: model.id, image: nil))
                downloadNext(index: index + 1)
                return
            }
            SDWebImageDownloader.shared.downloadImage(with: url) { image, data, error, finished in
                if let error = error {
                    print("Download failed ---------------- id: \(model.id!): \(error.localizedDescription)")
                }
                results.append((id: model.id, image: image))
                downloadNext(index: index + 1)
            }
        }
    
        downloadNext(index: 0)
    }

    
    
    func setAllImage(gellaryModel : [ImageModel]) {
        self.downloadImagesSequentially(urls: gellaryModel , completion: { (arrayImages) in
            for i in arrayImages {
                self.save(object: ["id" : i.id , "image" : i.image?.jpegData(compressionQuality: 0.9) ?? Data()], completionIsSave: {
                    print("Saved!!!!")
                })
            }
        })
    }
}
