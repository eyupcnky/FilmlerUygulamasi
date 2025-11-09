//
//  AnaSayfa.swift
//  FilmlerUygulamasi
//
//  Created by Eyyup on 7.10.2025.
//

import SwiftUI

struct AnaSayfa: View {
    @ObservedObject var viewModel = AnaSayfaViewModel()
    var body: some View {
        NavigationStack{
            List{
                ForEach(viewModel.kategorilerListesi){ kategori in
                    NavigationLink(destination: FilmSayfa(kategori: kategori)){
                        KategoriItem(kategori: kategori)
                    }
                    
                    
                }
            }.navigationTitle("Kategoriler")
                .onAppear{
                    viewModel.kategoriYukle()
                }
        }
    }
}

#Preview {
    AnaSayfa()
}
