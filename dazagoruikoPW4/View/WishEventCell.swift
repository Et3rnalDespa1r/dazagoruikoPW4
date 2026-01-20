//
//  WishEventCell.swift
//  dazagoruikoPW4
//
//  Created by Даниил on 20.01.2026.
//

import UIKit

final class WishEventCell: UICollectionViewCell {
    static let reuseIdentifier: String = "WishEventCell"
    
    private let wrapView: UIView = UIView()
    private let titleLabel: UILabel = UILabel()
    private let descriptionLabel: UILabel = UILabel()
    private let startDateLabel: UILabel = UILabel()
    private let endDateLabel: UILabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureWrap()
        configureTitleLabel()
        configureDescriptionLabel()
        configureStartDateLabel()
        configureEndDateLabel()
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with event: WishEventModel) {
        titleLabel.text = event.title
        descriptionLabel.text = event.description
        startDateLabel.text = "Start Date: \(event.startDate)"
        endDateLabel.text = "End Date: \(event.endDate)"
    }
    
    private func configureWrap() {
        addSubview(wrapView)
        wrapView.pin(to: self, Constants.cellWrapOffsetH)
        wrapView.layer.cornerRadius = Constants.cellWrapRadius
        wrapView.backgroundColor = .white
    }
    
    private func configureTitleLabel() {
        wrapView.addSubview(titleLabel)
        titleLabel.textColor = .black
        titleLabel.font = .boldSystemFont(ofSize: 18)
        // Исправлено на константы
        titleLabel.pinTop(to: wrapView, Constants.eventTitleTop)
        titleLabel.pinLeft(to: wrapView, Constants.eventTitleHorizontal)
    }
    
    private func configureDescriptionLabel() {
        wrapView.addSubview(descriptionLabel)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.font = .systemFont(ofSize: 14)
        descriptionLabel.numberOfLines = 0
        descriptionLabel.pinTop(to: titleLabel.bottomAnchor, Constants.eventDescTop)
        descriptionLabel.pinLeft(to: wrapView, Constants.eventDescHorizontal)
        descriptionLabel.pinRight(to: wrapView, Constants.eventDescHorizontal)
    }
    
    private func configureStartDateLabel() {
        wrapView.addSubview(startDateLabel)
        startDateLabel.textColor = .gray
        startDateLabel.font = .systemFont(ofSize: 12)
        startDateLabel.pinTop(to: descriptionLabel.bottomAnchor, Constants.eventStartTop)
        startDateLabel.pinLeft(to: wrapView, Constants.eventStartHorizontal)
    }
    
    private func configureEndDateLabel() {
        wrapView.addSubview(endDateLabel)
        endDateLabel.textColor = .gray
        endDateLabel.font = .systemFont(ofSize: 12)
        endDateLabel.pinTop(to: startDateLabel.bottomAnchor, Constants.eventEndTop)
        endDateLabel.pinLeft(to: wrapView, Constants.eventEndHorizontal)
        endDateLabel.pinBottom(to: wrapView, Constants.eventEndBottom)
    }
}
