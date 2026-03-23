import UIKit

final class UIKitDemoViewController: UIViewController {
    private let heroImageView = UIImageView(image: Asset.swiftGenMark.image)
    private let titleLabel = UILabel()
    private let bodyLabel = UILabel()
    private let countLabel = UILabel()
    private let refreshButton = UIButton(type: .system)
    private var reloadCount = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.title = L10n.uikitTitle
        view.backgroundColor = Asset.background.color
        
        configureViews()
        buildLayout()
        reloadContent()
    }
    
    private func configureViews() {
        heroImageView.translatesAutoresizingMaskIntoConstraints = false
        heroImageView.contentMode = .scaleAspectFit
        heroImageView.tintColor = Asset.accent.color
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = FontFamily.BebasNeue.bold.font(size: 34)
        titleLabel.textColor = Asset.accent.color
        titleLabel.numberOfLines = 0
        
        bodyLabel.translatesAutoresizingMaskIntoConstraints = false
        bodyLabel.font = FontFamily.SFUIText.medium.font(size: 17)
        bodyLabel.textColor = .secondaryLabel
        bodyLabel.numberOfLines = 0
        
        countLabel.translatesAutoresizingMaskIntoConstraints = false
        countLabel.font = FontFamily.SFUIText.heavyItalic.font(size: 20)
        countLabel.textColor = .label
        
        refreshButton.translatesAutoresizingMaskIntoConstraints = false
        var configuration = UIButton.Configuration.filled()
        configuration.baseBackgroundColor = Asset.accent.color
        configuration.cornerStyle = .large
        configuration.title = L10n.uikitButton
        refreshButton.configuration = configuration
        refreshButton.titleLabel?.font = FontFamily.SFUIText.bold.font(size: 17)
        refreshButton.addTarget(self, action: #selector(reloadTapped), for: .touchUpInside)
    }
    
    private func buildLayout() {
        let cardView = UIView()
        cardView.translatesAutoresizingMaskIntoConstraints = false
        cardView.backgroundColor = Asset.card.color
        cardView.layer.cornerRadius = 24
        
        let stackView = UIStackView(arrangedSubviews: [heroImageView, titleLabel, bodyLabel, countLabel, refreshButton])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 16
        
        view.addSubview(cardView)
        cardView.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            cardView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            cardView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            cardView.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            
            stackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 24),
            stackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 24),
            stackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -24),
            stackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -24),
            
            heroImageView.heightAnchor.constraint(equalToConstant: 88)
        ])
    }
    
    @objc
    private func reloadTapped() {
        reloadCount += 1
        reloadContent()
    }
    
    private func reloadContent() {
        titleLabel.text = L10n.uikitCardTitle
        bodyLabel.text = L10n.uikitBody
        countLabel.text = L10n.counterValue(reloadCount)
    }
}
