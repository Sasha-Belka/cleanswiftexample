//
//  DetailPresenter.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation

protocol IDetailPresenter {
    func makeModel(with character: CharacterResponse) -> DetailModel
}

final class DetailPresenter: IDetailPresenter {
    
    // MARK: IDetailPresenter
    
    func makeModel(with character: CharacterResponse) -> DetailModel {
        .init(
            avatarUrl: character.image,
            name: character.name
        )
    }
}
