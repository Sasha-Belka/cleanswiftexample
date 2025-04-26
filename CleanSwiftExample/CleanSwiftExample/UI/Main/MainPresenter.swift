//
//  MainPresenter.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation

protocol IMainPresenter {
    func makeCellModels(data: [CharacterResponse]) -> [CellModel]
}

final class MainPresenter: IMainPresenter {
    
    // MARK: IMainPresenter
    
    func makeCellModels(data: [CharacterResponse]) -> [CellModel] {
        data.map { CharacterTableViewCellModel(title: $0.name, avatarUrl: $0.image) }
    }
}
