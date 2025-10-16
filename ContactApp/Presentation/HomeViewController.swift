//
//  HomeViewController.swift
//  ContactApp
//
//  Created by Ayité FOLLY on 28/07/2025.
//

import UIKit
import Combine

class HomeViewController: UIViewController {
    
    //MARK: Properties
    var viewModel: HomeViewModel
    var navigator: MainCoordinator
    
    let tableView = UITableView()
    let cellId = "ItemTableViewCell"
    var safeArea: UILayoutGuide!
    
    private var subscribers = Set<AnyCancellable>()
    
    //MARK: Components
    var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Contact List"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        return label
    }()
    
    private lazy var loadingIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    private lazy var errorLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .systemRed
        label.numberOfLines = 0
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    //MARK: Init
    init(viewModel: HomeViewModel, navigator: MainCoordinator) {
        self.navigator = navigator
        self.viewModel = viewModel
        viewModel.fetchData()
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: Life cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Contact App"
        view.backgroundColor = .white
        safeArea = view.layoutMarginsGuide
        tableView.register(ItemTableViewCell.self, forCellReuseIdentifier: cellId)
        tableView.delegate = self
        tableView.dataSource = self
        self.setupLoadingIndicator()
        self.binding()
        self.setupTableView()
    }
    
    //MARK: Methods
    private func setupLoadingIndicator() {
        view.addSubview(errorLabel)
        view.addSubview(loadingIndicator)
        
        NSLayoutConstraint.activate([
            loadingIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            errorLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            errorLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            errorLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            errorLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
        
        view.bringSubviewToFront(errorLabel)
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: safeArea.topAnchor),
            tableView.leftAnchor.constraint(equalTo: view.leftAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.rightAnchor.constraint(equalTo: view.rightAnchor)
        ])
        
        tableView.dataSource = self
        tableView.delegate = self
        
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        tableView.layoutMargins = UIEdgeInsets.zero
        tableView.separatorStyle = .singleLine
        tableView.separatorColor = .separator
        
        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        tableView.refreshControl = refreshControl
    }
    
    @objc private func refreshData() {
        
        viewModel.contacts = []
        viewModel.fetchData()
        
        viewModel.$isLoading.sink { [weak self] isLoading in
            if !isLoading {
                DispatchQueue.main.async {
                    self?.tableView.refreshControl?.endRefreshing()
                }
            }
        }.store(in: &subscribers)
    }
    
    private func binding() {
        viewModel.$contacts.sink { [weak self] value in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.tableView.reloadData()
            }
        }.store(in: &subscribers)
        
        viewModel.$isLoading.sink { [weak self] isLoading in
            guard let self = self else { return }
            DispatchQueue.main.async {
                if isLoading {
                    self.loadingIndicator.startAnimating()
                    self.tableView.isHidden = true
                } else {
                    self.loadingIndicator.stopAnimating()
                }
            }
        }.store(in: &subscribers)
        
        viewModel.$isLoadingMore.sink { [weak self] isLoadingMore in
            guard let self = self else { return }
            DispatchQueue.main.async {
                if isLoadingMore {
                    let spinner = UIActivityIndicatorView(style: .medium)
                    spinner.startAnimating()
                    spinner.frame = CGRect(x: 0,
                                           y: 0,
                                           width: self.tableView.bounds.width,
                                           height: 44)
                    self.tableView.tableFooterView = spinner
                } else {
                    self.tableView.tableFooterView = nil
                }
            }
        }.store(in: &subscribers)
        
        viewModel.$errorMessage.sink { [weak self] errorMessage in
            guard let self = self else { return }
            DispatchQueue.main.async {
                if let error = errorMessage {
                    self.errorLabel.text = error
                    self.errorLabel.isHidden = false
                    self.tableView.isHidden = true
                    self.loadingIndicator.stopAnimating()
                } else {
                    self.errorLabel.isHidden = true
                    self.tableView.isHidden = false
                }
            }
        }.store(in: &subscribers)
    }
    
}

extension HomeViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.contacts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellId, for: indexPath) as? ItemTableViewCell
        let contacts = viewModel.contacts
        let contact = contacts[indexPath.row]
        cell?.configure(with: contact)
        return cell ?? UITableViewCell()
    }
}

extension HomeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let contact = viewModel.contacts[indexPath.row]
        navigator.openDetailContact(contact: contact)
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let lastSectionIndex = tableView.numberOfSections - 1
        let lastRowIndex = tableView.numberOfRows(inSection: lastSectionIndex) - 1
        
        if indexPath.section == lastSectionIndex && indexPath.row == lastRowIndex {
            if !viewModel.isLoading && !viewModel.isLoadingMore {
                viewModel.fetchData()
            }
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        44
    }
}
