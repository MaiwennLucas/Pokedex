//
//  PokeCardView.swift
//  Pokedex
//
//  Created by Apprenant 31 on 28/10/2026.
//

import SwiftUI

struct PokeCardView: View {
    let poke: Pokemon
    var body: some View {
        HStack{
            Image(poke.image).resizable().scaledToFit()
            Spacer()
            VStack(alignment: .trailing){
                Text(poke.name).font(.largeTitle).bold()
                ForEach(poke.types, id: \.self){type in
                    HStack{
                        Image(systemName: type.icon)
                        Text(type.nom).font(.title3)
                    }.font(.title3)
                }
                
            }.foregroundStyle(.white)
        }.padding()
            .background(LinearGradient(colors: gradColor(poketypes: poke.types), startPoint: .leading, endPoint: .trailing))
            .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview {
    PokeCardView(poke: pohm)
}
