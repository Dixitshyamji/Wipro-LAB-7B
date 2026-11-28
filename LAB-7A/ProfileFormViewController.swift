import UIKit

class ProfileFormViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let nameField = UITextField()
    private let nameErrorLabel = UILabel()

    private let emailField = UITextField()
    private let emailErrorLabel = UILabel()

    private let courseField = UITextField()
    private let courseErrorLabel = UILabel()

    private let submitButton = UIButton(type: .system)
    private let coursePicker = UIPickerView()

    private let courses = ["Select a course", "iOS Development", "Android Development", "Web Development", "Data Science", "Machine Learning"]

    private var selectedCourse: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profile Form"
        view.backgroundColor = .systemBackground
        setupScrollView()
        setupForm()
        setupKeyboardObservers()
        setupTapToDismiss()
    }

    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func setupForm() {
        let nameLabel = makeLabel(text: "Full Name")
        configureTextField(nameField, placeholder: "Enter your full name",
                          keyboardType: .default, contentType: .name,
                          accessibilityLabel: "Full Name")
        configureErrorLabel(nameErrorLabel)

        let emailLabel = makeLabel(text: "Email Address")
        configureTextField(emailField, placeholder: "Enter your email",
                          keyboardType: .emailAddress, contentType: .emailAddress,
                          accessibilityLabel: "Email Address")
        emailField.autocapitalizationType = .none
        configureErrorLabel(emailErrorLabel)

        let courseLabel = makeLabel(text: "Course")
        configureTextField(courseField, placeholder: "Select your course",
                          keyboardType: .default, contentType: nil,
                          accessibilityLabel: "Course Selection")
        courseField.inputView = coursePicker
        configureErrorLabel(courseErrorLabel)

        coursePicker.delegate = self
        coursePicker.dataSource = self

        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(pickerDoneTapped))
        let spacer = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spacer, doneButton], animated: false)
        courseField.inputAccessoryView = toolbar

        submitButton.translatesAutoresizingMaskIntoConstraints = false
        submitButton.setTitle("Submit", for: .normal)
        submitButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        submitButton.backgroundColor = .systemBlue
        submitButton.setTitleColor(.white, for: .normal)
        submitButton.layer.cornerRadius = 10
        submitButton.accessibilityLabel = "Submit Profile"
        submitButton.addTarget(self, action: #selector(submitTapped), for: .touchUpInside)

        nameField.delegate = self
        emailField.delegate = self

        let stack = UIStackView(arrangedSubviews: [
            nameLabel, nameField, nameErrorLabel,
            emailLabel, emailField, emailErrorLabel,
            courseLabel, courseField, courseErrorLabel,
            submitButton
        ])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false

        stack.setCustomSpacing(16, after: nameErrorLabel)
        stack.setCustomSpacing(16, after: emailErrorLabel)
        stack.setCustomSpacing(16, after: courseErrorLabel)
        stack.setCustomSpacing(32, after: courseErrorLabel)

        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -24),

            nameField.heightAnchor.constraint(equalToConstant: 44),
            emailField.heightAnchor.constraint(equalToConstant: 44),
            courseField.heightAnchor.constraint(equalToConstant: 44),
            submitButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    private func makeLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .systemFont(ofSize: 15, weight: .medium)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }

    private func configureTextField(
        _ field: UITextField,
        placeholder: String,
        keyboardType: UIKeyboardType,
        contentType: UITextContentType?,
        accessibilityLabel: String
    ) {
        field.translatesAutoresizingMaskIntoConstraints = false
        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.font = .systemFont(ofSize: 16)
        field.keyboardType = keyboardType
        field.textContentType = contentType
        field.accessibilityLabel = accessibilityLabel
        field.returnKeyType = .next
        field.autocorrectionType = .no
    }

    private func configureErrorLabel(_ label: UILabel) {
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 13)
        label.textColor = .systemRed
        label.numberOfLines = 0
        label.isHidden = true
    }

    private func setupKeyboardObservers() {
        NotificationCenter.default.addObserver(
            self, selector: #selector(keyboardWillShow(_:)),
            name: UIResponder.keyboardWillShowNotification, object: nil
        )
        NotificationCenter.default.addObserver(
            self, selector: #selector(keyboardWillHide(_:)),
            name: UIResponder.keyboardWillHideNotification, object: nil
        )
    }

    private func setupTapToDismiss() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        let inset = frame.height - view.safeAreaInsets.bottom
        scrollView.contentInset.bottom = inset
        scrollView.verticalScrollIndicatorInsets.bottom = inset
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        scrollView.contentInset.bottom = 0
        scrollView.verticalScrollIndicatorInsets.bottom = 0
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    @objc private func pickerDoneTapped() {
        courseField.resignFirstResponder()
    }

    @objc private func submitTapped() {
        view.endEditing(true)
        let isValid = validateForm()
        if isValid {
            let name = nameField.text ?? ""
            let email = emailField.text ?? ""
            let course = selectedCourse ?? ""

            let alert = UIAlertController(
                title: "Profile Submitted",
                message: "Name: \(name)\nEmail: \(email)\nCourse: \(course)",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    }

    private func validateForm() -> Bool {
        var isValid = true

        let name = nameField.text?.trimmingCharacters(in: .whitespaces) ?? ""
        if name.isEmpty {
            showError(nameErrorLabel, message: "Name is required.")
            highlightField(nameField)
            isValid = false
        } else if name.count < 2 {
            showError(nameErrorLabel, message: "Name must be at least 2 characters.")
            highlightField(nameField)
            isValid = false
        } else {
            clearError(nameErrorLabel)
            resetField(nameField)
        }

        let email = emailField.text?.trimmingCharacters(in: .whitespaces) ?? ""
        if email.isEmpty {
            showError(emailErrorLabel, message: "Email is required.")
            highlightField(emailField)
            isValid = false
        } else if !isValidEmail(email) {
            showError(emailErrorLabel, message: "Enter a valid email address.")
            highlightField(emailField)
            isValid = false
        } else {
            clearError(emailErrorLabel)
            resetField(emailField)
        }

        if selectedCourse == nil || selectedCourse == courses[0] {
            showError(courseErrorLabel, message: "Please select a course.")
            highlightField(courseField)
            isValid = false
        } else {
            clearError(courseErrorLabel)
            resetField(courseField)
        }

        return isValid
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }

    private func showError(_ label: UILabel, message: String) {
        label.text = message
        label.isHidden = false
    }

    private func clearError(_ label: UILabel) {
        label.text = nil
        label.isHidden = true
    }

    private func highlightField(_ field: UITextField) {
        field.layer.borderColor = UIColor.systemRed.cgColor
        field.layer.borderWidth = 1.0
        field.layer.cornerRadius = 6
    }

    private func resetField(_ field: UITextField) {
        field.layer.borderColor = nil
        field.layer.borderWidth = 0
    }
}

extension ProfileFormViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == nameField {
            emailField.becomeFirstResponder()
        } else if textField == emailField {
            courseField.becomeFirstResponder()
        }
        return true
    }
}

extension ProfileFormViewController: UIPickerViewDelegate, UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return courses.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return courses[row]
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if row == 0 {
            courseField.text = nil
            selectedCourse = nil
        } else {
            courseField.text = courses[row]
            selectedCourse = courses[row]
        }
    }
}
