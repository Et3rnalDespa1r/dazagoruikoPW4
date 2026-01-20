//
//  CustomSlider.swift
//  dazagoruikoPW3
//
//  Created by Даниил on 10.11.2025.
//

import UIKit

final class CustomSlider: UIView {
    var valueChanged: ((Double) -> Void)?
    private let slider = UISlider()
    private let titleView = UILabel()

    init(title: String, min: Double, max: Double) {
        super.init(frame: .zero)
        titleView.text = title
        slider.minimumValue = Float(min)
        slider.maximumValue = Float(max)
        slider.addTarget(self, action: #selector(sliderValueChanged), for: .valueChanged)
        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) not implemented") }

    private func configureUI() {
        backgroundColor = .clear
        
        addSubview(slider)
        addSubview(titleView)
        
        titleView.pinCenterX(to: self)
        titleView.pinTop(to: self, Constants.sliderTitleTop)
        titleView.pinLeft(to: self, Constants.sliderTitleSide)
        
        slider.pinTop(to: titleView.bottomAnchor)
        slider.pinCenterX(to: self)
        slider.pinBottom(to: self, Constants.sliderBottom)
        slider.pinLeft(to: self, Constants.sliderTitleSide)
    }

    @objc private func sliderValueChanged() {
        valueChanged?(Double(slider.value))
    }
}
