//
//  PokeView.swift
//  Pokedex
//
//  Created by Apprenant 31 on 28/10/2026.
//

import SwiftUI
import SwiftData
struct PokemonView: View {
    @State private var showDeleteAlert = false
    func evolutionToString(poke: Pokemon) -> String{
        var evolutionNames = ""
        for i in poke.evolution{
            evolutionNames += " " + i + ","
        }
        evolutionNames.removeLast()
        return evolutionNames
    }
    let poke: Pokemon
    @Environment(\.modelContext) var dbContext
    @Query var dataPokemons: [Pokemon]
    var body: some View {
        ZStack {
            LinearGradient(colors: gradColor(poketypes: poke.types), startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            ScrollView{
                VStack(alignment: .leading){
                    Text(poke.name).bold().font(.largeTitle).padding(.leading, 120)
                    ZStack{
                        AsyncImage(url:
                                    URL(string: poke.image)
                        ){ image in
                            image.resizable()
                                .shadow(radius: 4)
                        }
                        placeholder: {
                            ProgressView()
                        }
                        .frame(width: 400, height: 400)
                    }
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
                    Text("\(Image(systemName: "scalemass")) Poids : \(poke.weight, specifier: "%.1f") kg").padding()
                    if !poke.evolution.isEmpty{
                        HStack{
                            Image(systemName: "square.arrowtriangle.4.outward")
                            Text("Evolutions : " + evolutionToString(poke: poke))
                        }.padding()
                    }
                    Text("Description :").font(.title3).bold()
                    Text(poke.desc)
                }.padding()
            }
        }.toolbar {
            
            ToolbarItem(placement: .destructiveAction) {
                Button {
                    showDeleteAlert = true
                } label: {
                    Image(systemName: "trash")
                        .foregroundStyle(.white)
                        .bold()
                }
            }
        }
        .alert("Supprimer \(poke.name) ?", isPresented: $showDeleteAlert) {
                    Button("Supprimer", role: .destructive) {
                        dbContext.delete(poke)
                        //dismiss() //
                    }
                    Button("Annuler", role: .cancel) { }
                } message: {
                    Text("Cette action supprimera définitivement \(poke.name) de la base de données.")
                }
    }
}

#Preview {
    PokemonView(poke: pohmotte)
}
