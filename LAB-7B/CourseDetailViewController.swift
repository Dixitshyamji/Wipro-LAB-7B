import UIKit

class CourseDetailViewController: UIViewController {

    private let course: Course
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    init(course: Course) {
        self.course = course
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = course.name
        view.backgroundColor = .systemBackground
        navigationItem.largeTitleDisplayMode = .never
        setupLayout()
        populateContent()
    }

    private func setupLayout() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        contentStack.axis = .vertical
        contentStack.spacing = 20
        contentStack.isLayoutMarginsRelativeArrangement = true
        contentStack.layoutMargins = UIEdgeInsets(top: 24, left: 20, bottom: 24, right: 20)

        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func populateContent() {
        let headerIcon = UIImageView(image: UIImage(systemName: "book.circle.fill"))
        headerIcon.tintColor = .systemBlue
        headerIcon.contentMode = .scaleAspectFit
        headerIcon.translatesAutoresizingMaskIntoConstraints = false
        headerIcon.heightAnchor.constraint(equalToConstant: 60).isActive = true

        contentStack.addArrangedSubview(headerIcon)
        contentStack.addArrangedSubview(makeCard(title: "Instructor", value: course.instructor, icon: "person.fill"))
        contentStack.addArrangedSubview(makeCard(title: "Duration", value: course.duration, icon: "clock.fill"))
        contentStack.addArrangedSubview(makeDescriptionCard())
        contentStack.addArrangedSubview(makePrerequisitesCard())
    }

    private func makeCard(title: String, value: String, icon: String) -> UIView {
        let container = UIView()
        container.backgroundColor = .secondarySystemGroupedBackground
        container.layer.cornerRadius = 12

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = .systemBlue
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.setContentHuggingPriority(.required, for: .horizontal)

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 13, weight: .medium)
        titleLabel.textColor = .secondaryLabel

        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        valueLabel.textColor = .label

        let textStack = UIStackView(arrangedSubviews: [titleLabel, valueLabel])
        textStack.axis = .vertical
        textStack.spacing = 2

        let hStack = UIStackView(arrangedSubviews: [iconView, textStack])
        hStack.axis = .horizontal
        hStack.spacing = 14
        hStack.alignment = .center
        hStack.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(hStack)

        NSLayoutConstraint.activate([
            iconView.widthAnchor.constraint(equalToConstant: 28),
            hStack.topAnchor.constraint(equalTo: container.topAnchor, constant: 14),
            hStack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            hStack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            hStack.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -14)
        ])

        return container
    }

    private func makeDescriptionCard() -> UIView {
        let container = UIView()
        container.backgroundColor = .secondarySystemGroupedBackground
        container.layer.cornerRadius = 12

        let titleLabel = UILabel()
        titleLabel.text = "Description"
        titleLabel.font = .systemFont(ofSize: 13, weight: .medium)
        titleLabel.textColor = .secondaryLabel

        let bodyLabel = UILabel()
        bodyLabel.text = course.description
        bodyLabel.font = .systemFont(ofSize: 15)
        bodyLabel.textColor = .label
        bodyLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [titleLabel, bodyLabel])
        stack.axis = .vertical
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: container.topAnchor, constant: 14),
            stack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -14)
        ])

        return container
    }

    private func makePrerequisitesCard() -> UIView {
        let container = UIView()
        container.backgroundColor = .secondarySystemGroupedBackground
        container.layer.cornerRadius = 12

        let titleLabel = UILabel()
        titleLabel.text = "Prerequisites"
        titleLabel.font = .systemFont(ofSize: 13, weight: .medium)
        titleLabel.textColor = .secondaryLabel

        let items: [UIView] = course.prerequisites.map { prerequisite in
            let bullet = UILabel()
            bullet.text = "•"
            bullet.font = .systemFont(ofSize: 15)
            bullet.textColor = .systemBlue
            bullet.setContentHuggingPriority(.required, for: .horizontal)

            let label = UILabel()
            label.text = prerequisite
            label.font = .systemFont(ofSize: 15)
            label.textColor = .label

            let row = UIStackView(arrangedSubviews: [bullet, label])
            row.axis = .horizontal
            row.spacing = 8
            return row
        }

        let listStack = UIStackView(arrangedSubviews: items)
        listStack.axis = .vertical
        listStack.spacing = 6

        let outerStack = UIStackView(arrangedSubviews: [titleLabel, listStack])
        outerStack.axis = .vertical
        outerStack.spacing = 8
        outerStack.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(outerStack)

        NSLayoutConstraint.activate([
            outerStack.topAnchor.constraint(equalTo: container.topAnchor, constant: 14),
            outerStack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            outerStack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            outerStack.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -14)
        ])

        return container
    }
}
