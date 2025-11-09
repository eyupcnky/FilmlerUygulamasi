//
//  KategoriItem.swift
//  FilmlerUygulamasi
//
//  Created by Eyyup on 7.10.2025.
//

import SwiftUI

struct KategoriItem: View {
    var kategori = Kategoriler()
    var body: some View {
        Text(kategori.kategori_ad!)
    }
}

/*#Preview {
    KategoriItem()
}
*/
