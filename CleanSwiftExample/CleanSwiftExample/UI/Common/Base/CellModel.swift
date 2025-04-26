//
//  CellModel.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Foundation

public protocol CellModel {
    var cellClass: AnyClass { get }
}

public extension CellModel {
    var reuseIdentifier: String { String(describing: cellClass) }
}
