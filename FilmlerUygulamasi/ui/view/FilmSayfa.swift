//
//  ContentView.swift
//  FilmlerUygulamasi
//
//  Created by Eyyup on 23.09.2025.
//

import SwiftUI

struct FilmSayfa: View {
    @ObservedObject var viewModel = FilmSayfaviewModel()
    
    var kategori = Kategoriler()
    var body: some View {
      
           GeometryReader {geometry in
               let ekranGenislik = geometry.size.width
               let itemGenislik = (ekranGenislik-40)/2
               ScrollView {
                   LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())],spacing: 20){
                       ForEach(viewModel.filmlerListesi){ film in
                       NavigationLink(destination:FilmDetay(film: film)){
                           FilmTasarim(film: film, genislik: itemGenislik)
                       }
                       
                       
                   }
               }
                   
               }.padding(10)
                   .navigationTitle(kategori.kategori_ad!)
                   .onAppear{
                       viewModel.filmlerYukle(kategori_id: Int(kategori.kategori_id!)!)
                       
                   }
           }
        
    }
}

/*#Preview {
    FilmSayfa()
}*/
