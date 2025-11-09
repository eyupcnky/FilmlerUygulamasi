//
//  FilmTasarim.swift
//  FilmlerUygulamasi
//
//  Created by Eyyup on 23.09.2025.
//

import SwiftUI

struct FilmTasarim: View {
    var film = Filmler()
    var genislik = 0.0
    var body: some View {
        VStack(spacing:5){
            AsyncImage(url: URL(string: "http://kasimadalan.pe.hu/filmler/resimler/\(film.film_resim!)")){image in
                image.resizable()
            }placeholder: {
                ProgressView()
            }
            Text("\(film.film_ad!)")
            Text("Sepete Ekle")
                .padding(5)
                .foregroundColor(.white)
                .background(.blue)
                .cornerRadius(5)
                .padding(.bottom,5)
        }.background(Rectangle().fill(.white).shadow(radius: 3))
    }
}

/*#Preview {
    FilmTasarim()
}*/
