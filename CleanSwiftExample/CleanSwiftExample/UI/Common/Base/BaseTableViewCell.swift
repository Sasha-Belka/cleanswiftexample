//
//  BaseTableViewCell.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit

protocol BaseTableViewCell: UITableViewCell {
    func configure(with model: CellModel)
}

public extension CellModel {
    
    func createCell(
        tableView: UITableView,
        indexPath: IndexPath
    ) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: reuseIdentifier) as? BaseTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: self)
        return cell
    }
}
