//
//  MainRouter.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit


protocol IMainRouter {
    func showDetailViewController(with character: BOCharacter)
}

final class MainRouter: IMainRouter {

    // MARK: - Properties
    weak var view: MainViewController?
    private let detailAssembly: IDetailAssembly = DetailAssembly()

    // MARK: IMainRouter

    func showDetailViewController(with character: BOCharacter) {
        let vc = detailAssembly.assemble(character: character)
        view?.navigationController?.pushViewController(vc, animated: true)
    }
}
