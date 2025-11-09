//
//  AnaSayfaViewModel.swift
//  FilmlerUygulamasi
//
//  Created by Eyyup on 7.10.2025.
//

import Foundation
import Combine
class AnaSayfaViewModel : ObservableObject{
    @Published var kategorilerListesi = [Kategoriler]()
    
    func kategoriYukle(){
        let url = URL(string: "http://kasimadalan.pe.hu/filmler/tum_kategoriler.php")!
        
        URLSession.shared.dataTask(with: url){ data, response, error in
            do{
                let cevap = try JSONDecoder().decode(KategorilerCevap.self, from: data!)
                if let liste = cevap.kategoriler{
                    DispatchQueue.main.async {
                        self.kategorilerListesi = liste
                    }
                }
            }catch{
                print(error.localizedDescription)
            }
        }.resume()
    }
}
