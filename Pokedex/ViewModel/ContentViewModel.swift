//
//  ContentViewModel.swift
//  Pokedex
//
//  Created by Apprenant 20 on 26/11/2026.
//

import SwiftUI
import Observation

@Observable
class ContentViewModel {
    private var selectedTypes: Set<PokeType> = []
    var showedPokemons: [Pokemon] = pokemons
    private var filteredPokemons: [Pokemon] = []
    
    func filterPokemon(type: PokeType){
        if selectedTypes.contains(type) {
            selectedTypes.remove(type)
        } else {
            selectedTypes.insert(type)
        }
        
        if selectedTypes.isEmpty {
            filteredPokemons = pokemons
        } else {
            filteredPokemons.removeAll()
            filteredPokemons = pokemons.filter { pokemon in
                        selectedTypes.isEmpty ||
                selectedTypes.allSatisfy{ pokemon.types.contains($0) }
                    }
//            for pokemon in pokemons {
//                if pokemon.types.contains(selectedTypes){
//                    filteredPokemons.append(pokemon)
//                }
//            }
        }
        showedPokemons = filteredPokemons
        print(selectedTypes)
    }
    
    func showSelectedType(type: PokeType) -> Double{
        if selectedTypes == [] || selectedTypes.contains(type){
            return 1.0
        } else {
            return 0.4
        }
    }
    
}
