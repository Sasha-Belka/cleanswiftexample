//
//  RickAndMortyService.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Combine

protocol IRickAndMortyService {
    func getCharacters() async throws -> CharactersResponse
}

final class RickAndMortyService: IRickAndMortyService {

    // Dependencies
    private let networkService: INetworkService

    // MARK: - Initialization

    init(
        networkService: INetworkService = NetworkService()
    ) {
        self.networkService = networkService
    }

    // MARK: - IRickAndMortyService
    
    func getCharacters() async throws -> CharactersResponse {
        do {
            let result: CharactersResponse = try await networkService.request(
                .init(
                    endpoint: "/character"
                )
            )
                        
            return result
        } catch {
            throw error
        }
    }
}

