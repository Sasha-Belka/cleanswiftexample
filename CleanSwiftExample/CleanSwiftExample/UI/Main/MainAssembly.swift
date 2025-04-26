//
//  MainAssembly.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit

protocol IMainAssembly {
    func assemble() -> UIViewController
}

final class MainAssembly: IMainAssembly {
    
    // Dependencies
    
    // MARK: - Initialization
    
    init(
    ) {
    }

    func assemble(
    ) -> UIViewController {
        let presenter: IMainPresenter = MainPresenter()
        let rickAndMortyService: IRickAndMortyService = RickAndMortyService()
        let interactor: MainInteractor = MainInteractor(
            presenter: presenter,
            rickAndMortyService: rickAndMortyService
        )
        let view: MainViewController = MainViewController(
            interactor: interactor
        )
        interactor.view = view
        return view
    }
}
