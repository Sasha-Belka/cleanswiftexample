//
//  MainInteractor.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation

protocol IMainInteractor {
    func fetchCharacters()
    var cellModels: [CellModel] { get set }
}

final class MainInteractor: IMainInteractor {
    
    // MARK: - Properties
    private var presenter: IMainPresenter?
    private let rickAndMortyService: IRickAndMortyService
    
    weak var view: IMainViewController?
    var cellModels: [CellModel] = []
    
    // MARK: - Initialization
    
    init(
        presenter: IMainPresenter,
        rickAndMortyService: IRickAndMortyService
    ) {
        self.presenter = presenter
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
                self?.cellModels = self?.presenter?.makeCellModels(data: data.results) ?? []
                self?.view?.stopActivity()
                self?.view?.reloadData()
            }
        }
    }
}
