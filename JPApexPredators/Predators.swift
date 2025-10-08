//
//  Predators.swift
//  JPApexPredators
//
//  Created by Ravindra Gaikwad on 15/09/25.
//

import Foundation

class Predators {
    var apexPredators: [ApexPredator] = []
    var allApexPredators: [ApexPredator] = []
    
    init() {
        decodeApexPredators()
    }
    
    func decodeApexPredators() {
        if let url = Bundle.main.url(forResource: "jpapexpredators", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                allApexPredators = try decoder.decode([ApexPredator].self, from: data)
                apexPredators = allApexPredators
            } catch {
                print("Error decoding JSON data: \(error)")
            }
        }
    }
    
    func search(for searchTerm: String) -> [ApexPredator] {
        if searchTerm.isEmpty {
            return apexPredators
        } else {
            return apexPredators.filter { predator in
                predator.name.localizedCaseInsensitiveContains(searchTerm)
            }
        }
    }
    
    func sort(by alphabetical: Bool) {
        return apexPredators.sort { preditor1, preditor2 in
            if alphabetical {
                preditor1.name < preditor2.name
            } else {
                preditor1.id < preditor2.id
            }
        }
    }
    
    func filter(by type: APType) {
        if type != .all {
            apexPredators = allApexPredators.filter { predator in
                predator.type == type
            }
        } else {
            apexPredators = allApexPredators
        }
    }
}
