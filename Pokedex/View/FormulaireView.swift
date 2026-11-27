//
//  FormulaireView.swift
//  Pokedex
//
//  Created by Apprenant 20 on 26/11/2026.
//

import SwiftUI

struct FormulaireView: View {

    @State var name: String = ""
    @State var image: String = ""
    @State var taille: String = ""
    @State var poids: String = ""
    @State var evolution: String = ""
    @State var description: String = ""
    @State var newType: Int = 0
    @State var types: [PokeType] = []
    
    func addType(newType: Int){
        switch newType{
            case 1:
                types.append(.acier)
            case 2:
                types.append(.electrique)
            case 3:
                types.append(.glace)
            case 4:
                types.append(.fee)
            case 5:
                types.append(.combat)
            case 6:
                types.append(.plante)
            case 7:
                types.append(.normale)
            case 8:
                types.append(.poison)
            case 9:
                types.append(.feu)
            case 10:
                types.append(.eau)
            case 11:
                types.append(.insecte)
            case 12:
                types.append(.vol)
            default:
                types = []
        }
    }
    
    var body: some View {
        ZStack {
            Color(.bg).ignoresSafeArea()
            VStack{
                TextField("Nom du Pokémon", text: $name).padding().background(.white)
                TextField("Image du Pokémon", text: $image).padding().background(.white)
                TextField("Taille", text: $taille).padding().background(.white)
                TextField("Poids", text: $poids).padding().background(.white)
                TextField("Évolution", text: $evolution).padding().background(.white)
                TextField("Description", text: $description).padding().background(.white)
                Picker("", selection: $newType){
                    Text("Acier").foregroundStyle(.white).tag(0)
                    Text("Électrique").foregroundStyle(.white).tag(1)
                    Text("Glace").foregroundStyle(.white).tag(2)
                    Text("Fée").foregroundStyle(.white).tag(3)
                    Text("Combat").foregroundStyle(.white).tag(4)
                    Text("Plante").foregroundStyle(.white).tag(5)
                    Text("Normal").foregroundStyle(.white).tag(6)
                    Text("Poison").foregroundStyle(.white).tag(7)
                    Text("Feu").foregroundStyle(.white).tag(8)
                    Text("Eau").foregroundStyle(.white).tag(9)
                    Text("Insecte").foregroundStyle(.white).tag(10)
                    Text("Vol").foregroundStyle(.white).tag(11)
                }.pickerStyle(.wheel)
                Button("Ajouter type"){
                    addType(newType: newType)
                }
                Button{
                    if name.isEmpty || image.isEmpty || taille.isEmpty || poids.isEmpty || evolution.isEmpty || description.isEmpty || types.isEmpty{
                        print("Veuillez remplir tous les champs")
                        return
                    }
                    let newPokemon = Pokemon(name: name, image: image, types: types, size: Double(taille) ?? 0, weight: Double(poids) ?? 0, evolution: [evolution], description: description)
                    pokemons.append(newPokemon)
                    print(newPokemon)
                } label: {
                    Text("Ajouter pokémon").font(.title3).foregroundStyle(.white)
                        .bold()
                        .padding(5)
                        .background(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                }
            }
        }
    }
}

#Preview {
    FormulaireView()
}

/*
 var name: String
 var image: String
 var types: [PokeType]
 var size: Double
 var weight: Double
 var evolution: [String]
 var description: String
 */
