import UIKit

final class WishMakerViewController: UIViewController {
    
    private let model = BackgroundColorModel()
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private var slidersStack: UIStackView!
    private let actionStack = UIStackView()
    private let buttonsStack = UIStackView()
    
    private let addWishButton = UIButton(type: .system)
    private let scheduleWishesButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }

    private func configureUI() {
        view.backgroundColor = model.color
        configureTitle()
        configureDescription()
        
        configureActionStack()
        configureButtonsStack()
        configureSliders()

    }
    
    // MARK: - Title & Description

    private func configureTitle() {
        titleLabel.text = "WishMaker"
        titleLabel.font = .boldSystemFont(ofSize: Constants.titleFontSize)
        titleLabel.textColor = .white
        view.addSubview(titleLabel)
        
        titleLabel.pinCenterX(to: view)
        titleLabel.pinTop(to: view.safeAreaLayoutGuide.topAnchor, Constants.titleTop)
    }

    private func configureDescription() {
        descriptionLabel.text = "This app will bring you joy and will fulfill three of your wishes!"
        descriptionLabel.font = .systemFont(ofSize: Constants.descriptionFontSize)
        descriptionLabel.textColor = .white
        descriptionLabel.numberOfLines = 0
        view.addSubview(descriptionLabel)
        
        descriptionLabel.pinCenterX(to: view)
        descriptionLabel.pinLeft(to: view, Constants.descriptionSide)
        descriptionLabel.pinRight(to: view, Constants.descriptionSide)
        descriptionLabel.setContentCompressionResistancePriority(.required, for: .vertical)
        descriptionLabel.pinTop(to: titleLabel.bottomAnchor, Constants.descriptionTop)
    }
    
    private func configureActionStack() {
        actionStack.axis = .vertical
        view.addSubview(actionStack)
        actionStack.spacing = Constants.stackSpacing
        
        configureAddWishButton()
        configureScheduleButton()
        
        for button in [addWishButton, scheduleWishesButton] {
            actionStack.addArrangedSubview(button)
        }
        
        actionStack.pinBottom(to: view.safeAreaLayoutGuide.bottomAnchor, Constants.stackBottom)
        actionStack.pinHorizontal(to: view, Constants.stackSide)
    }
    
    private func configureAddWishButton() {
        addWishButton.backgroundColor = .white
        addWishButton.setTitleColor(.systemPink, for: .normal)
        addWishButton.setTitle(Constants.buttonText, for: .normal)
        addWishButton.layer.cornerRadius = Constants.buttonRadius
        addWishButton.addTarget(self, action: #selector(addWishButtonPressed), for: .touchUpInside)
        addWishButton.setHeight(Constants.buttonHeight)
    }
    
    private func configureScheduleButton() {
        scheduleWishesButton.backgroundColor = .white
        scheduleWishesButton.setTitleColor(.systemPink, for: .normal)
        scheduleWishesButton.setTitle("Schedule wish granting", for: .normal)
        scheduleWishesButton.layer.cornerRadius = Constants.buttonRadius
        scheduleWishesButton.addTarget(self, action: #selector(scheduleWishButtonPressed), for: .touchUpInside)
        scheduleWishesButton.setHeight(Constants.buttonHeight)
    }

    // MARK: - Sliders

    private func configureSliders() {
        slidersStack = UIStackView()
        slidersStack.axis = .vertical
        slidersStack.spacing = Constants.sliderSpacing
        slidersStack.backgroundColor = .white.withAlphaComponent(0.9)
        slidersStack.layer.cornerRadius = Constants.slidersCornerRadius
        slidersStack.layoutMargins = UIEdgeInsets(
            top: Constants.layoutMargin,
            left: Constants.layoutMargin,
            bottom: Constants.layoutMargin,
            right: Constants.layoutMargin
        )
        slidersStack.isLayoutMarginsRelativeArrangement = true
        view.addSubview(slidersStack)

        let sliderRed = CustomSlider(title: "Red", min: Constants.sliderMin, max: Constants.sliderMax)
        let sliderGreen = CustomSlider(title: "Green", min: Constants.sliderMin, max: Constants.sliderMax)
        let sliderBlue = CustomSlider(title: "Blue", min: Constants.sliderMin, max: Constants.sliderMax)

        [sliderRed, sliderGreen, sliderBlue].forEach { slidersStack.addArrangedSubview($0) }

        slidersStack.pinCenterX(to: view)
        slidersStack.pinHorizontal(to: view, Constants.commonSide)
            
        slidersStack.pinTop(to: descriptionLabel.bottomAnchor, Constants.slidersToDescription)
            
        sliderRed.valueChanged = { [weak self] value in
            self?.model.update(red: CGFloat(value))
            self?.updateBackgroundColor()
        }
        sliderGreen.valueChanged = { [weak self] value in
            self?.model.update(green: CGFloat(value))
            self?.updateBackgroundColor()
        }
        sliderBlue.valueChanged = { [weak self] value in
            self?.model.update(blue: CGFloat(value))
            self?.updateBackgroundColor()
        }
    }

    // MARK: - Buttons

    private func configureButtonsStack() {
        buttonsStack.axis = .vertical
        buttonsStack.spacing = Constants.stackSpacing
        view.addSubview(buttonsStack)

        let hexButton = createStyledButton(title: "Ввести HEX", action: #selector(openHexInput))
        let randomButton = createStyledButton(title: "Случайный цвет", action: #selector(applyRandomColor))
        let toggleButton = createStyledButton(title: "Показать/Скрыть слайдеры", action: #selector(toggleSliders))

        [hexButton, randomButton, toggleButton].forEach { buttonsStack.addArrangedSubview($0) }

        buttonsStack.pinCenterX(to: view)
        buttonsStack.pinHorizontal(to: view, Constants.commonSide)
            
        slidersStack.pinTop(to: descriptionLabel.bottomAnchor, Constants.slidersToDescription)
    }

    private func createStyledButton(title: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = Constants.buttonCornerRadius
        button.addTarget(self, action: action, for: .touchUpInside)
        button.setHeight(Constants.buttonHeight)
        return button
    }

    @objc
    private func addWishButtonPressed() {
        let vc = WishStoringViewController()
        vc.view.backgroundColor = view.backgroundColor // Передаем цвет
        present(vc, animated: true)
    }
    
    @objc
    private func scheduleWishButtonPressed() {
        let vc = WishCalendarViewController()
        vc.view.backgroundColor = view.backgroundColor // Передаем цвет
        navigationController?.pushViewController(vc, animated: true)
    }

    // MARK: - Actions

    private func updateBackgroundColor() {
        let currentColor = model.color
        view.backgroundColor = currentColor
        addWishButton.setTitleColor(currentColor, for: .normal)
        scheduleWishesButton.setTitleColor(currentColor, for: .normal)
    }

    @objc private func toggleSliders() {
        slidersStack.isHidden.toggle()
    }

    @objc private func applyRandomColor() {
        model.randomize()
        updateBackgroundColor()
    }

    @objc private func openHexInput() {
        let alert = UIAlertController(title: "Введите HEX", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "#FF00FF" }
        alert.addAction(UIAlertAction(title: "OK", style: .default) { [weak self] _ in
            guard let hex = alert.textFields?.first?.text,
                  let color = UIColor(hex: hex) else { return }
            self?.view.backgroundColor = color
        })
        present(alert, animated: true)
    }
}
