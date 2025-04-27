//
//  MainPresenter.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation
import UIKit

protocol IMainPresenter {
    func makeCellModels() -> [CellModel]
}

final class MainPresenter: IMainPresenter {
    
    private let coreDataService: ICoreDataService
    
    init(
        coreDataService: ICoreDataService
    ) {
        self.coreDataService = coreDataService
    }
    
    // MARK: IMainPresenter
    
    func makeCellModels() -> [CellModel] {
        coreDataService.getCharacters().map {
            CharacterTableViewCellModel(id: Int($0.id), title: $0.name ?? "", avatarUrl: $0.avatarUrl ?? "")
        }
    }
}
