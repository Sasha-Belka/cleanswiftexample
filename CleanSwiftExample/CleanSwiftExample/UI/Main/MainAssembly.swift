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
        let rickAndMortyService: IRickAndMortyService = RickAndMortyService()
        let coreDataService: ICoreDataService = CoreDataService()
        let presenter: IMainPresenter = MainPresenter(coreDataService: coreDataService)
        let router: MainRouter = MainRouter()
        let interactor: MainInteractor = MainInteractor(
            presenter: presenter,
            router: router,
            rickAndMortyService: rickAndMortyService,
            coreDataService: coreDataService
        )
        let view: MainViewController = MainViewController(
            interactor: interactor
        )
        interactor.view = view
        router.view = view
        return view
    }
}
