//
//  WishEventCreationView.swift
//  dazagoruikoPW4
//

import UIKit

final class WishEventCreationView: UIViewController {
    
    var onEventCreated: ((WishEventModel) -> Void)?
    
    private let titleField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Event Title"
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    private let descriptionField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Event Description"
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    private let startDatePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .compact
        picker.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return picker
    }()
    
    private let endDatePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .compact
        picker.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return picker
    }()
    
    private let selectWishButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Select from Saved Wishes", for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
        return button
    }()
    
    private let saveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Save Event", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = Constants.creationCornerRadius
        return button
    }()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        // ИСПОЛЬЗУЕМ КОНСТАНТУ вместо 16
        stack.spacing = Constants.creationStackSpacing
        stack.distribution = .fillProportionally
        return stack
    }()
    
    private let calendarManager = CalendarManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        configureUI()
    }
    
    private func configureUI() {
        stackView.addArrangedSubview(selectWishButton)
        stackView.addArrangedSubview(UILabel(text: "Title"))
        stackView.addArrangedSubview(titleField)
        
        stackView.addArrangedSubview(UILabel(text: "Description"))
        stackView.addArrangedSubview(descriptionField)
        
        let startStack = UIStackView(arrangedSubviews: [UILabel(text: "Start Date"), startDatePicker])
        startStack.axis = .horizontal
        stackView.addArrangedSubview(startStack)
        
        let endStack = UIStackView(arrangedSubviews: [UILabel(text: "End Date"), endDatePicker])
        endStack.axis = .horizontal
        stackView.addArrangedSubview(endStack)
        
        view.addSubview(stackView)
        view.addSubview(saveButton)
        
        stackView.pinTop(to: view.safeAreaLayoutGuide.topAnchor, Constants.creationOffset)
        stackView.pinHorizontal(to: view, Constants.creationOffset)
        
        saveButton.pinBottom(to: view.safeAreaLayoutGuide.bottomAnchor, Constants.creationOffset)
        saveButton.pinHorizontal(to: view, Constants.creationOffset)
        saveButton.setHeight(Constants.creationButtonHeight)
        
        saveButton.addTarget(self, action: #selector(savePressed), for: .touchUpInside)
        selectWishButton.addTarget(self, action: #selector(selectWishPressed), for: .touchUpInside)
    }
    
    @objc
    private func selectWishPressed() {
        let defaults = UserDefaults.standard
        guard let wishes = defaults.array(forKey: Constants.wishesKey) as? [String], !wishes.isEmpty else {
            return
        }
        
        let alert = UIAlertController(title: "Select Wish", message: nil, preferredStyle: .actionSheet)
        for wish in wishes {
            alert.addAction(UIAlertAction(title: wish, style: .default, handler: { [weak self] _ in
                self?.titleField.text = wish
            }))
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
    
    @objc
    private func savePressed() {
        guard let title = titleField.text, !title.isEmpty,
              let description = descriptionField.text, !description.isEmpty else {
            return
        }
        
        let calendarEvent = CalendarEventModel(
            title: title,
            startDate: startDatePicker.date,
            endDate: endDatePicker.date,
            note: description
        )
        
        let wishEvent = WishEventModel(
            title: title,
            description: description,
            startDate: formatDate(startDatePicker.date),
            endDate: formatDate(endDatePicker.date)
        )
            
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            guard let self = self else { return }
                
            let success = self.calendarManager.create(eventModel: calendarEvent)
                
            DispatchQueue.main.async {
                if success {
                    self.onEventCreated?(wishEvent)
                    self.dismiss(animated: true)
                } else {
                    let alert = UIAlertController(title: "Error", message: "Failed to create event. Check permissions.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    self.present(alert, animated: true)
                }
            }
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

fileprivate extension UILabel {
    convenience init(text: String) {
        self.init()
        self.text = text
        self.font = .systemFont(ofSize: Constants.eventDescFontSize, weight: .medium)
        self.textColor = .gray
    }
}
