//
//  DonneesStruct.swift
//  Pokedex
//
//  Created by Apprenant 31 on 26/10/2026.
//
import SwiftUI
import Foundation
import Observation
import SwiftData
import CoreLocation

@Model
final class Pokemon {
    var name: String
    var image: String
    var types: [PokeType]
    var size: Double
    var weight: Double
    var evolution: [String]
    var desc: String
    var latitude: Double
    var longitude: Double
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    init(name: String, image: String, types: [PokeType], size: Double, weight: Double, evolution: [String], desc: String, latitude: Double, longitude: Double) {
        self.name = name
        self.size = size
        self.weight = weight
        self.types = types
        self.image = image
        self.desc = desc
        self.latitude = latitude
        self.longitude = longitude
        self.evolution = evolution
    }
}

enum PokeType: String, CaseIterable, Codable{
    
    case acier, electrique, glace, fee, combat, plante, normale, poison, feu, eau, insecte, vol
    
    var color: Color {
        switch self{
        case .acier:
            return .acier
        case .electrique:
            return .electrik
        case .glace:
            return .glace
        case .fee:
            return .fee
        case .combat:
            return .combat
        case .plante:
            return .plante
        case .normale:
            return .normalee
        case .poison:
            return .poison
        case .feu:
            return .feu
        case .eau:
            return .eau
        case .insecte:
            return .insecte
        case .vol:
            return .vol
            
        }
    }
    
    var icon: String {
        switch self{
        case .acier:
            return "gear"
        case .electrique:
            return "bolt.fill"
        case .glace:
            return "snowflake"
        case .fee:
            return "wand.and.sparkles"
        case .combat:
            return "hand.raised.palm.facing"
        case .plante:
            return "leaf.fill"
        case .normale:
            return "moonphase.full.moon"
        case .poison:
            return "bubbles.and.sparkles.fill"
        case .feu:
            return "flame.fill"
        case .eau:
            return "drop.fill"
        case .insecte:
            return "ant"
        case .vol:
            return "wind"
            
        }
    }
    
    var nom: String {
        switch self{
        case .acier:
            return "Acier"
        case .electrique:
            return "Élèctrik"
        case .glace:
            return "Glace"
        case .fee:
            return "Fée"
        case .combat:
            return "Combat"
        case .plante:
            return "Plante"
        case .normale:
            return "Normal"
        case .poison:
            return "Poison"
        case .feu:
            return "Feu"
        case .eau:
            return "Eau"
        case .insecte:
            return "Insecte"
        case .vol:
            return "Vol"
            
        }
    }
}

var pohm = Pokemon(name: "Pohm",
                   image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/921.png",
                   types: [.electrique], size: 0.3, weight: 2.5, evolution: ["Pohmotte","Pohmarmotte"], desc: """
    Les poches sur ses joues sont peu développées. Elles ne produisent de l’électricité que lorsqu’il les frotte avec ses coussinets.
    """, latitude: 43.2590, longitude: 5.3810)

var pohmotte = Pokemon(name: "Pohmotte",
                       image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/922.png",
                       types: [.electrique,.combat], size: 0.6, weight: 6.5, evolution: ["Pohmarmotte"], desc: """
    Quand on attaque son groupe, ce Pokémon est le premier à riposter. Il défait ses adversaires avec un art martial qui repose sur l’électricité.
    """, latitude: 43.2592, longitude: 5.3813)

var blizzi = Pokemon(name: "Blizzi",
                     image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/459.png",
                     types: [.plante,.glace], size: 1, weight: 50.5, evolution: ["Blizzaroi"], desc: """
    Il descend au pied des montagnes en hiver, puis il rejoint les pics enneigés au printemps.
    """, latitude: 43.2595, longitude: 5.3814)

var forgelina = Pokemon(name: "Forgelina",
                        image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/959.png",
                        types: [.fee,.acier], size: 0.7, weight: 1112.8, evolution: [], desc: """
    Ce Pokémon très intelligent et hardi jette des rochers dans les airs puis les frappe avec son marteau en visant les Corvaillus qui volent.
    """, latitude: 43.2596, longitude: 5.3818)

var bulbizarre = Pokemon(name: "Bulbizarre",
                         image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/001.png",
                         types: [.plante,.poison], size: 0.7, weight: 6.9, evolution: [], desc: """
    Il porte dès la naissance une graine sur son dos qui grandit au fil du temps. Elle absorbe les rayons du soleil pour lui fournir l'énergie nécessaire à sa croissance.
    """, latitude: 43.2597, longitude: 5.3818)

var salameche = Pokemon(name: "Salamèche",
                        image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/004.png",
                        types: [.feu], size: 0.85, weight: 8.5, evolution: [], desc: """
    La flamme au bout de sa queue reflète sa santé et ses émotions. Elle brûle faiblement s'il est fatigué, mais devient vive et intense lorsqu'il est en pleine forme ou en colère.
    """, latitude: 43.2839, longitude: 5.3712)

var carapuce = Pokemon(name: "Carapuce",
                       image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/007.png",
                       types: [.eau], size: 0.5, weight: 9, evolution: [], desc: """
    Sa carapace lisse et arrondie réduit la résistance dans l'eau, ce qui lui permet de nager très vite. En cas de danger, il s'y rétracte et projette de puissants jets d'eau.
    """, latitude: 43.2951, longitude: 5.3744)

var chenipan = Pokemon(name: "Chenipan",
                       image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/010.png",
                       types: [.insecte], size: 0.3, weight: 2.9, evolution: [], desc: """
    Pour se protéger des prédateurs, il libère une odeur nauséabonde par les antennes rouges sur sa tête. Il dévore d'immenses quantités de feuilles avant d'évoluer.
    """, latitude: 43.3041, longitude: 5.3945)

var coconfort = Pokemon(name: "Coconfort",
                        image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/014.png",
                        types: [.insecte,.poison], size: 0.6, weight: 10, evolution: [], desc: """
    Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
    """, latitude: 43.2832, longitude: 5.3921)

var roucool = Pokemon(name: "Roucool",
                      image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/016.png",
                      types: [.normale,.vol], size: 0.3, weight: 1.8, evolution: [], desc: """
    De nature docile, il préfère éviter les combats en battant des ailes pour soulever des nuages de poussière. Son sens de l'orientation infaillible lui permet de toujours retrouver son nid.
    """, latitude: 43.2967, longitude: 5.3611)

var rattata = Pokemon(name: "Rattata",
                      image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/019.png",
                      types: [.normale], size: 0.3, weight: 3.5, evolution: [], desc: """
Vivant et très prudent, il s'adapte à n'importe quel environnement pour survivre. Ses incisives poussent en continu, l'obligeant à ronger des objets durs en permanence.
""", latitude: 43.3027, longitude: 5.3806)

var pikachu = Pokemon(name: "Pikachu",
                      image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/025.png",
                      types: [.electrique], size: 0.4, weight: 6, evolution: [], desc: """
    Il stocke de l'électricité dans les poches rouges de ses joues. Lorsqu'il est menacé ou excité, il libère de puissantes décharges électriques.
    """, latitude: 43.2698, longitude: 5.3958)

var melofee = Pokemon(name: "Mélofée",
                      image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/035.png",
                      types: [.fee], size: 0.6, weight: 7.5, evolution: [], desc: """
    Très rare et timide, il apparaît surtout les nuits de pleine lune. Il accumule la lumière lunaire dans ses ailes pour pouvoir flotter légèrement dans les airs.
    """, latitude: 43.2943, longitude: 5.3583)

var goupix = Pokemon(name: "Goupix",
                     image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/037.png",
                     types: [.feu], size: 0.6, weight: 9.9, evolution: [], desc: """
    Il naît avec une seule queue blanche qui se divise en six magnifiques queues flamboyantes à mesure qu'il grandit. Une flamme brûle en permanence au fond de son corps.
    """, latitude: 43.3112, longitude: 5.3905)

var rondoudou = Pokemon(name: "Rondoudou",
                        image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/039.png",
                        types: [.normale,.fee], size: 0.5, weight: 5.5, evolution: [], desc: """
    Il gonfle ses poumons pour chanter une berceuse douce et envoûtante qui endort quiconque l'écoute. Il gonfle ses joues de colère si son public s'endort avant la fin.
    """, latitude: 43.2624, longitude: 5.3718)

var miaouss = Pokemon(name: "Miaouss",
                      image: "https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/052.png",
                      types: [.normale], size: 0.4, weight: 4.2, evolution: [], desc: """
    Fasciné par tout ce qui brille, il passe ses nuits à arpenter les rues à la recherche de pièces de monnaie. La pièce dorée sur son front scintille lorsqu'il utilise ses attaques.
    """, latitude: 43.2974, longitude: 5.3812)


func gradColor(poketypes: [PokeType]) -> [Color]{
    var colorArray: [Color] = []
    for type in poketypes{
        colorArray += [type.color]
    }
    return colorArray
}

var pokemons = [pohm, pohmotte, blizzi, forgelina, bulbizarre, salameche, carapuce, chenipan, coconfort, roucool, rattata, pikachu, melofee, goupix, rondoudou, miaouss]
