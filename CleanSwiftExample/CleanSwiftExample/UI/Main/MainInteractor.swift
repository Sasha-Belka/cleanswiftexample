//
//  MainInteractor.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation

protocol IMainInteractor {
    func fetchCharacters()
    func showDetailVC(with indexPath: IndexPath)
    var cellModels: [CellModel] { get set }
}

final class MainInteractor: IMainInteractor {
    
    // MARK: - Properties
    private var presenter: IMainPresenter?
    private let rickAndMortyService: IRickAndMortyService
    private let router: IMainRouter
    
    weak var view: IMainViewController?
    private var characters: [CharacterResponse] = []
    var cellModels: [CellModel] = []
    
    // MARK: - Initialization
    
    init(
        presenter: IMainPresenter,
        router: IMainRouter,
        rickAndMortyService: IRickAndMortyService
    ) {
        self.presenter = presenter
        self.router = router
        self.rickAndMortyService = rickAndMortyService
    }
    
    // MARK: Public
    
    func fetchCharacters() {
        Task {
            await view?.showActivity()
            
            guard let data = try? await rickAndMortyService.getCharacters() else {
                await view?.stopActivity()
                return
            }
            
            await MainActor.run { [weak self] in
                self?.characters = data.results
                self?.cellModels = self?.presenter?.makeCellModels(data: data.results) ?? []
                self?.view?.stopActivity()
                self?.view?.reloadData()
            }
        }
    }
    
    func showDetailVC(with indexPath: IndexPath) {
        router.showDetailViewController(with: characters[indexPath.row])
    }
}
