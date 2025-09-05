//
//  ViewController.swift
//  GalleryApp
//
//  Created by Jency kotadiya on 03/09/25.
//

import UIKit
import SDWebImage
import Network

class HomeVC: UIViewController {

    //MARK: - Outlet
    @IBOutlet weak var colImages: UICollectionView!
    
    //--------------------------------------------------------------------------
    
    //MARK: - Custom Variables
    
    var modelImage: ImageModel!
    var arrModelImage: [ImageModel] = []
    var viewModel = HomeVM()
    var page : Int = 1
    var isLoading : Bool = true
    var isNetworkAvailable : Bool = true
    //--------------------------------------------------------------------------
    
    //MARK: - Custom Methods
    
    func setUpView() {
        self.setObserver()
        self.applyTheme()
    }
    
    func setObserver() {
      
        self.viewModel.onImageUpdated = { [weak self] (arrImage) in
          
            guard let self = self else { return }
            if(!arrImage.isEmpty) {
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.colImages.reloadData()
                }
            }
          
        }
    }

    func applyTheme() {
    
        self.view.backgroundColor = .white
        self.colImages.delegate = self
        self.colImages.dataSource = self
        self.colImages.backgroundColor = .clear
        
        let nibImage = UINib(nibName: "ImageCell", bundle: nil)
        self.colImages.register(nibImage, forCellWithReuseIdentifier: "ImageCell")
        let layout = PinterestLayout()
        self.colImages.collectionViewLayout = layout
        layout.delegate = self
        layout.cellPadding = 5
        layout.numberOfColumns = 3
        

    }
    
    
    //--------------------------------------------------------------------------
    
    //MARK: - Actions
    
    
    //--------------------------------------------------------------------------
    
    //MARK: - LifeCycle Methods
    
    deinit {
        debugPrint("‼️‼️‼️ deinit : \(self) ‼️‼️‼️")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        self.navigationItem.title = "Hii \(UserDefaults.standard.userData?.name ?? "")!"
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.setUpView()
        
        let monitor = NWPathMonitor()
        let queue = DispatchQueue.global(qos: .background)
        monitor.pathUpdateHandler = { path in
            let isConnected = path.status == .satisfied
            DispatchQueue.main.async {
                self.isNetworkAvailable = isConnected
                
                if isConnected {
                    self.viewModel.showDataApiCalling(page: self.page)
                } else {
                    self.viewModel.arrFectchedImage = DatabaseHelper.shared.fetchGalleryData()
                }
                self.colImages.reloadData()
            }
            monitor.cancel() 
        }
        monitor.start(queue: queue)
    }

    //--------------------------------------------------------------------------
}

//MARK: - Extensions


//MARK: - UICollection view delagate and datasource -

extension HomeVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    // --------------------------------------------------------------------------------------------------
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.viewModel.numberOfCount(isNetworkAvailable)
    }
    
    // --------------------------------------------------------------------------------------------------
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCell", for: indexPath) as! ImageCell
        
        if self.isNetworkAvailable {
            let url = self.viewModel.cellForRowAtIndexPath(indexPath.row).downloadUrl ?? ""
            cell.imgGallery.sd_setImage(with: URL(string: url))
        }else {
            let url = self.viewModel.cellForRowAtIndexPathFetchData(indexPath.row).image ?? Data()
            cell.imgGallery.image = UIImage(data: url)
        }
        
        return cell
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        
            let contentHeight = scrollView.contentSize.height
            let frameHeight = scrollView.frame.size.height

        if offsetY > (contentHeight - frameHeight * 1.5) {
                if !self.isLoading {
                    self.page = self.page + 1
                    self.isLoading = true
                    self.viewModel.showDataApiCalling(page: self.page)
                }
            }
    }
}

//--------------------------------------------------------------------------

extension HomeVC: PinterestLayoutDelegate {
    func collectionView(collectionView: UICollectionView, heightForImageAtIndexPath indexPath: IndexPath, withWidth: CGFloat) -> CGFloat {
        let imgheight = Int.random(in: Range(100...500))
        
        return CGFloat(imgheight)
    }

    func collectionView(collectionView: UICollectionView, heightForAnnotationAtIndexPath indexPath: IndexPath, withWidth: CGFloat) -> CGFloat {
        return 0.0
    }
}
