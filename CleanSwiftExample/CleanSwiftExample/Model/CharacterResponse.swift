//
//  CharacterResponse.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation

struct CharactersResponse: Decodable {
    let info: Info
    let results: [CharacterResponse]
}

struct Info: Decodable {
    let count: Int?
    let pages: Int?
    let next: String?
    let prev: String?
}

struct CharacterResponse: Identifiable, Decodable, Hashable {
    let id: Int
    let name: String
    let species: String
    let image: String
}
