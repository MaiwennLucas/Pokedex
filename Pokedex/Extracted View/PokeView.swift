//
//  PokeView.swift
//  Pokedex
//
//  Created by Apprenant 31 on 28/10/2026.
//

import SwiftUI

struct PokemonView: View {
    func evolutionToString(poke: Pokemon) -> String{
        var evolutionNames = ""
        for i in poke.evolution{
            evolutionNames += " " + i + ","
        }
        evolutionNames.removeLast()
        return evolutionNames
    }
    let poke: Pokemon
    var body: some View {
        ZStack {
            LinearGradient(colors: gradColor(poketypes: poke.types), startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            ScrollView{
                VStack(alignment: .leading){
                    Text(poke.name).bold().font(.largeTitle).padding(.leading, 120)
                    Image(poke.image).resizable().scaledToFit()
                    
                    HStack {
                        Image(systemName: "info.circle")
                        Text("Types :")
                        VStack{
                            ForEach(poke.types, id: \.self){type in
                                Text("\(Image(systemName: type.icon)) \(type.nom)")
                            }
                        }
                    }.padding()
                    Text("\(Image(systemName: "ruler")) Taille : \(poke.size, specifier: "%.1f") m").padding()
                    Text("\(Image(systemName: "scalemass")) Poids : \(poke.weight, specifier: "%.1f") m").padding()
                    if !poke.evolution.isEmpty{
                        HStack{
                            Image(systemName: "square.arrowtriangle.4.outward")
                            Text("Evolutions : " + evolutionToString(poke: poke))
                        }.padding()
                    }
                    Text("Description :").font(.title3).bold()
                    Text(poke.description)
                }.padding()
            }
        }
    }
}

#Preview {
    PokemonView(poke: pohm)
}
