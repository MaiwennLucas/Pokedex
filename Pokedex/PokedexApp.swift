//
//  PokedexApp.swift
//  Pokedex
//
//  Created by Apprenant 31 on 26/10/2026.
//

import SwiftUI
import SwiftData

@main
struct DemoBasicPokemonApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Pokédex", systemImage: "list.bullet") {
                    ContentView()
                }
                Tab("Map", systemImage: "map.fill") {
                    //PokemonMapView()
                }
            }
        }
        .modelContainer(for: Pokemon.self) { result in
            switch result {
            case .success(let container):
                seedIfNeeded(context: container.mainContext)
            case .failure(let error):
                print("Erreur SwiftData : \(error)")
            }
        }
    }
    
    private func seedIfNeeded(context: ModelContext) {
        let count = (try? context.fetchCount(FetchDescriptor<Pokemon>())) ?? 0
        guard count == 0 else { return }
        
        for pokemon in pokemons {
            context.insert(
                Pokemon(name: pokemon.name,
                        image: pokemon.image,
                        types: pokemon.types,
                        size: pokemon.size,
                        weight: pokemon.weight,
                        evolution: pokemon.evolution,
                        desc: pokemon.desc,
                        latitude: pokemon.latitude,
                        longitude: pokemon.longitude
                       )
            )
        }
    }
}
