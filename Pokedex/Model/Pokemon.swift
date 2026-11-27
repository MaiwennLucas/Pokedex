//
//  DonneesStruct.swift
//  Pokedex
//
//  Created by Apprenant 31 on 26/10/2026.
//
import SwiftUI
import Foundation
import Observation

@Observable
class Pokemon: Identifiable{
    var name: String
    var image: String
    var types: [PokeType]
    var size: Double
    var weight: Double
    var evolution: [String]
    var description: String
    
    init(name: String, image: String, types: [PokeType], size: Double, weight: Double, evolution: [String], description: String) {
        self.name = name
        self.image = image
        self.types = types
        self.size = size
        self.weight = weight
        self.evolution = evolution
        self.description = description
    }
}

enum PokeType: String, CaseIterable{
    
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

var pohm = Pokemon(name: "Pohm",image: "921", types: [.electrique], size: 0.3, weight: 2.5, evolution: ["Pohmotte","Pohmarmotte"], description: """
    Les poches sur ses joues sont peu développées. Elles ne produisent de l’électricité que lorsqu’il les frotte avec ses coussinets.
    """)

var pohmotte = Pokemon(name: "Pohmotte",image: "922", types: [.electrique,.combat], size: 0.6, weight: 6.5, evolution: ["Pohmarmotte"], description: """
    Quand on attaque son groupe, ce Pokémon est le premier à riposter. Il défait ses adversaires avec un art martial qui repose sur l’électricité.
    """)

var blizzi = Pokemon(name: "Blizzi",image: "459", types: [.plante,.glace], size: 1, weight: 50.5, evolution: ["Blizzaroi"], description: """
    Il descend au pied des montagnes en hiver, puis il rejoint les pics enneigés au printemps.
    """)

var forgelina = Pokemon(name: "Forgelina",image: "959", types: [.fee,.acier], size: 0.7, weight: 1112.8, evolution: [], description: """
    Ce Pokémon très intelligent et hardi jette des rochers dans les airs puis les frappe avec son marteau en visant les Corvaillus qui volent.
    """)

var bulbizarre = Pokemon(name: "Bulbizarre",image: "001", types: [.plante,.poison], size: 0.7, weight: 6.9, evolution: [], description: """
    Il porte dès la naissance une graine sur son dos qui grandit au fil du temps. Elle absorbe les rayons du soleil pour lui fournir l'énergie nécessaire à sa croissance.
    """)

var salameche = Pokemon(name: "Salamèche",image: "004", types: [.feu], size: 0.85, weight: 8.5, evolution: [], description: """
    La flamme au bout de sa queue reflète sa santé et ses émotions. Elle brûle faiblement s'il est fatigué, mais devient vive et intense lorsqu'il est en pleine forme ou en colère.
    """)

var carapuce = Pokemon(name: "Carapuce",image: "007", types: [.eau], size: 0.5, weight: 9, evolution: [], description: """
    Sa carapace lisse et arrondie réduit la résistance dans l'eau, ce qui lui permet de nager très vite. En cas de danger, il s'y rétracte et projette de puissants jets d'eau.
    """)

var chenipan = Pokemon(name: "Chenipan",image: "010", types: [.insecte], size: 0.3, weight: 2.9, evolution: [], description: """
    Pour se protéger des prédateurs, il libère une odeur nauséabonde par les antennes rouges sur sa tête. Il dévore d'immenses quantités de feuilles avant d'évoluer.
    """)

var coconfort = Pokemon(name: "Coconfort",image: "014", types: [.insecte,.poison], size: 0.6, weight: 10, evolution: [], description: """
    Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.
    """)

var roucool = Pokemon(name: "Roucool",image: "016", types: [.normale,.vol], size: 0.3, weight: 1.8, evolution: [], description: """
    De nature docile, il préfère éviter les combats en battant des ailes pour soulever des nuages de poussière. Son sens de l'orientation infaillible lui permet de toujours retrouver son nid.
    """)

var rattata = Pokemon(name: "Rattata",image: "019", types: [.normale], size: 0.3, weight: 3.5, evolution: [], description: """
Vivant et très prudent, il s'adapte à n'importe quel environnement pour survivre. Ses incisives poussent en continu, l'obligeant à ronger des objets durs en permanence.
""")

var pikachu = Pokemon(name: "Pikachu",image: "025", types: [.electrique], size: 0.4, weight: 6, evolution: [], description: """
    Il stocke de l'électricité dans les poches rouges de ses joues. Lorsqu'il est menacé ou excité, il libère de puissantes décharges électriques.
    """)

var melofee = Pokemon(name: "Mélofée",image: "035", types: [.fee], size: 0.6, weight: 7.5, evolution: [], description: """
    Très rare et timide, il apparaît surtout les nuits de pleine lune. Il accumule la lumière lunaire dans ses ailes pour pouvoir flotter légèrement dans les airs.
    """)

var goupix = Pokemon(name: "Goupix",image: "037", types: [.feu], size: 0.6, weight: 9.9, evolution: [], description: """
    Il naît avec une seule queue blanche qui se divise en six magnifiques queues flamboyantes à mesure qu'il grandit. Une flamme brûle en permanence au fond de son corps.
    """)

var rondoudou = Pokemon(name: "Rondoudou",image: "039", types: [.normale,.fee], size: 0.5, weight: 5.5, evolution: [], description: """
    Il gonfle ses poumons pour chanter une berceuse douce et envoûtante qui endort quiconque l'écoute. Il gonfle ses joues de colère si son public s'endort avant la fin.
    """)

var miaouss = Pokemon(name: "Miaouss",image: "052", types: [.normale], size: 0.4, weight: 4.2, evolution: [], description: """
    Fasciné par tout ce qui brille, il passe ses nuits à arpenter les rues à la recherche de pièces de monnaie. La pièce dorée sur son front scintille lorsqu'il utilise ses attaques.
    """)


func gradColor(poketypes: [PokeType]) -> [Color]{
    var colorArray: [Color] = []
    for type in poketypes{
        colorArray += [type.color]
    }
    return colorArray
}

var pokemons = [pohm, pohmotte, blizzi, forgelina, bulbizarre, salameche, carapuce, chenipan, coconfort, roucool, rattata, pikachu, melofee, goupix, rondoudou, miaouss]
