//
//  DetailPresenter.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation

protocol IDetailPresenter {
    func makeModel(with character: BOCharacter) -> DetailModel
}

final class DetailPresenter: IDetailPresenter {
    
    // MARK: IDetailPresenter
    
    func makeModel(with character: BOCharacter) -> DetailModel {
        .init(
            avatarUrl: character.avatarUrl ?? "",
            name: character.name ?? ""
        )
    }
}
