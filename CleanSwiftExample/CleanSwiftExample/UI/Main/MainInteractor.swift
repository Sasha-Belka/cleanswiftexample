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
    private let coreDataService: ICoreDataService
    private let router: IMainRouter
    
    weak var view: IMainViewController?
    var cellModels: [CellModel] = []
    
    // MARK: - Initialization
    
    init(
        presenter: IMainPresenter,
        router: IMainRouter,
        rickAndMortyService: IRickAndMortyService,
        coreDataService: ICoreDataService
    ) {
        self.presenter = presenter
        self.router = router
        self.rickAndMortyService = rickAndMortyService
        self.coreDataService = coreDataService
    }
    
    // MARK: Public
    
    func fetchCharacters() {
        Task {
            await view?.showActivity()
            
            try? await rickAndMortyService.getCharacters()
            
            await MainActor.run { [weak self] in
                self?.updateModels()
            }
        }
    }
    
    func showDetailVC(with indexPath: IndexPath) {
        guard let id = (cellModels[indexPath.row] as? CharacterTableViewCellModel)?.id,
              let character = coreDataService.getCharacterById(id) else { return }
        router.showDetailViewController(with: character)
    }
    
    // MARK: - Private
    
    private func updateModels() {
        cellModels = presenter?.makeCellModels() ?? []
        view?.stopActivity()
        view?.reloadData()
    }
}
