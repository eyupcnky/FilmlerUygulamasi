//
//  FilmDetay.swift
//  FilmlerUygulamasi
//
//  Created by Eyyup on 23.09.2025.
//

import SwiftUI

struct FilmDetay: View {
    var film = Filmler()
    var body: some View {
        VStack{
            AsyncImage(url: URL(string: "http://kasimadalan.pe.hu/filmler/resimler/\(film.film_resim!)"))
            
            Text("\(film.film_yil!)")
            Button("Sepete Ekle"){
                
            }.foregroundColor(.white)
                .padding()
                .background(Color.blue)
                .cornerRadius(10)
        }.navigationTitle("\(film.film_ad!)")
    }
}

/*#Preview {
    FilmDetay()
}
*/
