//
//  RickAndMortyService.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Combine

protocol IRickAndMortyService {
    func getCharacters() async throws
}

final class RickAndMortyService: IRickAndMortyService {

    // Dependencies
    private let networkService: INetworkService
    private let coreDataService: ICoreDataService

    // MARK: - Initialization

    init(
        networkService: INetworkService = NetworkService(),
        coreDataService: ICoreDataService = CoreDataService()
    ) {
        self.networkService = networkService
        self.coreDataService = coreDataService
    }

    // MARK: - IRickAndMortyService
    func getCharacters() async throws {
        do {
            let result: CharactersResponse = try await networkService.request(
                .init(
                    endpoint: "/character"
                )
            )
            
            await MainActor.run {
                result.results.forEach { coreDataService.saveCharacter(character: $0)}
            }
        } catch {
            throw error
        }
    }
}

