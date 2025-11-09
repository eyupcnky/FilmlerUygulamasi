//
//  Yonetmenler.swift
//  FilmlerUygulamasi
//
//  Created by Eyyup on 23.09.2025.
//

import Foundation

class Yonetmenler:Identifiable, Codable{
    var yonetmen_id:String?
    var yonetmen_ad:String?
    
    
    init(){
        
    }
    
    init(yonetmen_id: String, yonetmen_ad: String) {
        self.yonetmen_id = yonetmen_id
        self.yonetmen_ad = yonetmen_ad
    }
}
