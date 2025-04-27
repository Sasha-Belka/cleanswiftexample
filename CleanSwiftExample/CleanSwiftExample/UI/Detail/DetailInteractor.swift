//
//  DetailInteractor.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation

protocol IDetailInteractor {
    func viewDidLoad()
}

final class DetailInteractor: IDetailInteractor {
    
    // MARK: - Properties
    private let presenter: IDetailPresenter
    
    weak var view: IDetailViewController?
    private let character: CharacterResponse
    
    // MARK: - Initialization
    
    init(
        presenter: IDetailPresenter,
        character: CharacterResponse
    ) {
        self.presenter = presenter
        self.character = character
    }
    
    // MARK: Public
    
    func viewDidLoad() {
        view?.setup(with: presenter.makeModel(with: character))
    }
}

