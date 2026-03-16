//
//  DataViewModel.swift
//  dynamic_Collection_View
//
//  Created by Mufiz  on 20/02/26.
//

import Foundation

class DataViewModel : NSObject {
    
    var welcomeData : Welcome?
    
    
    func getDetailsData(completion : @escaping (Bool) -> Void) {
        
        let url = APIKeys.base_Url + APIKeys.Endpoint.endP
        
        NetworkCall(url: url,method: .get,isJSONRequest: false).executeQuery() {
            (result : Result<Welcome,Error>) in
            
            switch result {
                
            case .success(let post):
                print(post)
                self.welcomeData = post
                completion(true)
            case .failure(let err):
                completion(false)
                print(err.localizedDescription)
                print("")
            }
        }
        
    }
    
}
