//
//  ContentView.swift
//  Pokedex
//
//  Created by Apprenant 31 on 26/10/2026.
//

import SwiftUI
import Foundation
import Observation
import SwiftData

struct ContentView: View {
    @State private var viewModel = ContentViewModel()
    @Query var dataPokemons: [Pokemon]
    var body: some View {
            NavigationStack {
                ZStack{
                    Color(.bg).ignoresSafeArea()
                    VStack{
                        HStack{
                            Text("Pokedex").font(.largeTitle).bold().foregroundStyle(.white)
                            NavigationLink(destination: FormulaireView()){
                                Image(systemName: "plus")
                                    .padding(10)
                                    .foregroundStyle(Color(.white))
                                    .font(.largeTitle)
                                    .background(.blue)
                                    .clipShape(Circle())
                            }
                        }
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack{
                                ForEach(PokeType.allCases, id: \.self){type in
                                    Button{
                                        viewModel.filterPokemon(type: type)
                                    } label: {
                                        Text(type.nom).font(.title3).foregroundStyle(.white)
                                            .bold()
                                            .padding(5)
                                            .background(type.color)
                                            .clipShape(RoundedRectangle(cornerRadius: 20))
                                            .opacity(viewModel.showSelectedType(type: type))
                                    }
                                }
                            }
                        }
                        ScrollView{
                            VStack {
                                ForEach(dataPokemons/*viewModel.showedPokemons*/){poke in
                                    NavigationLink(destination: PokemonView(poke: poke)){
                                        PokeCardView(poke: poke)
                                    }
                                }
                            }.padding()
                        }
                    }
                }
        }
    }
    

}


//
//
//#Preview {
//    ContentView(dataPokemons: <#[Pokemon]#>)
//}
