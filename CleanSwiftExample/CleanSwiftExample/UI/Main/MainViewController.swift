//
//  MainViewController.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit
import SnapKit

protocol IMainViewController: UIViewController {
    func reloadData()
}

final class MainViewController: UIViewController, IMainViewController {
    
    
    // MARK: UI elements
    
    private let tableView = UITableView()
    
    // MARK: Properties
    
    var interactor: IMainInteractor?
    
    // MARK: Initialization
    
    init(
        interactor: IMainInteractor
    ) {
        self.interactor = interactor

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: View lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        interactor?.fetchCharacters()
    }
    
    // MARK: Private
    
    private func setup() {
        setupTableView()
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.showsVerticalScrollIndicator = false
        tableView.separatorStyle = .none
        tableView.registerCell(CharacterTableViewCell.self)
        
        tableView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide.snp.edges)
        }
    }
    
    // MARK: IMainViewController
    
    func reloadData() {
        tableView.reloadData()
    }
        
}

// MARK: - UITableViewDataSource

extension MainViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return interactor?.cellModels.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        return interactor?.cellModels[indexPath.row].createCell(
            tableView: tableView,
            indexPath: indexPath
        ) ?? UITableViewCell()
    }
}

// MARK: - UITableViewDelegate

extension MainViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        interactor?.showDetailVC(with: indexPath)
    }
}
