//
//  ViewController.swift
//  dynamic_Collection_View
//
//  Created by Mufiz  on 20/02/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var collData: UICollectionView!

    var dataVM = DataViewModel()
    var data : [WelcomeElement] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        collData.register(UINib(nibName: DetailsCV_Cell.identifire, bundle: nil), forCellWithReuseIdentifier: DetailsCV_Cell.identifire)
        
        dataVM.getDetailsData { result in
            if result {
                print("Data Is Coming!")
                self.collData.reloadData()
                self.data = self.dataVM.welcomeData ?? []
            } else {
                print("Error Coming!")
            }
        }
        
        //
        //        if let flowLayout = collData.collectionViewLayout as? UICollectionViewFlowLayout {
        //            flowLayout.itemSize.width = collData.frame.width
        //            flowLayout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        //        }
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        if let flowLayout = collData.collectionViewLayout as? UICollectionViewFlowLayout {
            let width = collData.frame.width
            flowLayout.scrollDirection = .horizontal
            flowLayout.collectionView?.showsHorizontalScrollIndicator = false
            flowLayout.collectionView?.isPagingEnabled = true
            flowLayout.minimumInteritemSpacing = 0
            flowLayout.minimumLineSpacing = 0
            flowLayout.estimatedItemSize = CGSize(width: width, height: 100)
        }
    }
    
    //
    //    func infinetePaging() {
    //
    //        var dataMeet = data
    //
    //        for i in dataMeet {
    //
    //            data.append(i)
    //
    //        }
    //
    //        DispatchQueue.main.async {
    //            self.collData.reloadData()
    //        }
    //
    //    }
    
}

extension ViewController : UICollectionViewDelegate,UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: DetailsCV_Cell.identifire, for: indexPath) as! DetailsCV_Cell
        
        cell.lblTitle.text = data[indexPath.row].title
        cell.lblSubTitle.text = data[indexPath.row].body
        cell.vwBGMain.layer.cornerRadius = 16
        return cell
    }
        
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if indexPath.row == data.count - 1 {
            print("Append All To Start!")
            
            //            infinetePaging()
        }
    }
    
    //    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
    //        return UICollectionViewFlowLayout.automaticSize
    //    }
    
}
