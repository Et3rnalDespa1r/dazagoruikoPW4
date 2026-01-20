//
//  WishCalendarViewController.swift
//  dazagoruikoPW4
//
//  Created by Даниил on 20.01.2026.
//

import UIKit

final class WishCalendarViewController: UIViewController {
    
    private let defaults = UserDefaults.standard
    private var events: [WishEventModel] = []
    
    private let collectionView: UICollectionView = UICollectionView(
        frame: .zero,
        collectionViewLayout: UICollectionViewFlowLayout()
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        configureNavigation()
        loadEvents()
    }
    
    private func configureNavigation() {
        navigationItem.title = "Calendar"
            
        let addButton = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addEvent)
        )
        navigationItem.rightBarButtonItem = addButton
    }
    
    @objc
    private func addEvent() {
        let creationVC = WishEventCreationView()
        
        creationVC.onEventCreated = { [weak self] newEvent in
            guard let self = self else { return }
            self.events.append(newEvent)
            self.saveEvents()
            self.collectionView.reloadData()
        }
        
        present(creationVC, animated: true)
    }
    
    private func saveEvents() {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(events) {
            defaults.set(encoded, forKey: Constants.eventsKey)
        }
    }
    
    private func loadEvents() {
        if let savedData = defaults.data(forKey: Constants.eventsKey) {
            let decoder = JSONDecoder()
            if let loadedEvents = try? decoder.decode([WishEventModel].self, from: savedData) {
                events = loadedEvents
                collectionView.reloadData()
            }
        }
    }
    
    private func setupView() {
        configureCollection()
    }
    
    private func configureCollection() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.backgroundColor = .clear // Прозрачная, чтобы видеть фон
        collectionView.alwaysBounceVertical = true
        collectionView.showsVerticalScrollIndicator = false
        
        collectionView.contentInset = Constants.calendarContentInset
        
        collectionView.register(
            WishEventCell.self,
            forCellWithReuseIdentifier: WishEventCell.reuseIdentifier
        )
        
        view.addSubview(collectionView)
        
        collectionView.pinHorizontal(to: view)
        collectionView.pinBottom(to: view.safeAreaLayoutGuide.bottomAnchor)
        collectionView.pinTop(to: view.safeAreaLayoutGuide.topAnchor, Constants.calendarCollectionTop)
        
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.minimumInteritemSpacing = 0
            layout.minimumLineSpacing = Constants.stackSpacing
            layout.invalidateLayout()
        }
    }
}

extension WishCalendarViewController: UICollectionViewDataSource {
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return events.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: WishEventCell.reuseIdentifier,
            for: indexPath
        )
        
        guard let wishEventCell = cell as? WishEventCell else {
            return cell
        }
        
        let event = events[indexPath.item]
        wishEventCell.configure(with: event)
        
        return cell
    }
}

extension WishCalendarViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.bounds.width - 20, height: 130)
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        print("Cell tapped at index \(indexPath.item)")
    }
}
