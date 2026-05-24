import UIKit

class KeyboardViewController: UIInputViewController {

    private var loopButton: UIButton!
    private var counters: [Int] = Array(repeating: 0, count: 3)
    private var isLooping = false

    override func viewDidLoad() {
        super.viewDidLoad()

        let numberRow = UIStackView()
        numberRow.axis = .horizontal
        numberRow.distribution = .fillEqually
        numberRow.spacing = 8
        numberRow.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(numberRow)

        for i in 1...3 {
            let btn = UIButton(type: .system)
            btn.setTitle("\(i)", for: [])
            btn.titleLabel?.font = .systemFont(ofSize: 26, weight: .semibold)
            btn.backgroundColor = .systemBlue
            btn.setTitleColor(.white, for: [])
            btn.layer.cornerRadius = 10
            btn.tag = i
            btn.addTarget(self, action: #selector(numberTapped(_:)), for: .touchUpInside)
            numberRow.addArrangedSubview(btn)
        }

        loopButton = UIButton(type: .system)
        loopButton.setTitle("Loop", for: [])
        loopButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        loopButton.layer.cornerRadius = 10
        loopButton.translatesAutoresizingMaskIntoConstraints = false
        loopButton.addTarget(self, action: #selector(loopTapped), for: .touchUpInside)
        view.addSubview(loopButton)
        applyLoopStyle()

        NSLayoutConstraint.activate([
            numberRow.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            numberRow.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            numberRow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            numberRow.heightAnchor.constraint(equalToConstant: 64),

            loopButton.topAnchor.constraint(equalTo: numberRow.bottomAnchor, constant: 12),
            loopButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loopButton.widthAnchor.constraint(equalToConstant: 160),
            loopButton.heightAnchor.constraint(equalToConstant: 48),
        ])

        let heightConstraint = view.heightAnchor.constraint(equalToConstant: 240)
        heightConstraint.priority = .required - 1
        heightConstraint.isActive = true
    }

    @objc private func loopTapped() {
        isLooping.toggle()
        applyLoopStyle()
    }

    private func applyLoopStyle() {
        loopButton.backgroundColor = isLooping ? .systemOrange : .systemGray3
        loopButton.setTitleColor(isLooping ? .white : .label, for: [])
    }

    @objc private func numberTapped(_ sender: UIButton) {
        let width = sender.tag
        if isLooping {
            insertFullCycle(width: width)
            counters[width - 1] = 0
            isLooping = false
            applyLoopStyle()
        } else {
            let index = counters[width - 1]
            textDocumentProxy.insertText(letters(at: index, width: width))
            let modulus = Int(pow(26.0, Double(width)))
            counters[width - 1] = (index + 1) % modulus
        }
    }

    private func insertFullCycle(width: Int) {
        let modulus = Int(pow(26.0, Double(width)))
        var output = ""
        output.reserveCapacity(modulus * width)
        for i in 0..<modulus {
            output.append(letters(at: i, width: width))
        }
        textDocumentProxy.insertText(output)
    }

    private func letters(at index: Int, width: Int) -> String {
        var chars: [Character] = []
        var value = index
        for _ in 0..<width {
            let r = value % 26
            chars.append(Character(UnicodeScalar(65 + r)!))
            value /= 26
        }
        return String(chars.reversed())
    }
}
