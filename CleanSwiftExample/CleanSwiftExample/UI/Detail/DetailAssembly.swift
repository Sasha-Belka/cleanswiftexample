//
//  DetailAssembly.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit

protocol IDetailAssembly {
    func assemble(
        character: CharacterResponse
    ) -> UIViewController
}

final class DetailAssembly: IDetailAssembly {
    
    // Dependencies
    
    // MARK: - Initialization
    
    init(
    ) {
    }

    func assemble(
        character: CharacterResponse
    ) -> UIViewController {
        let presenter: IDetailPresenter = DetailPresenter()
        let interactor: DetailInteractor = DetailInteractor(
            presenter: presenter,
            character: character
        )
        let view: DetailViewController = DetailViewController(
            interactor: interactor
        )
        interactor.view = view
        return view
    }
}
