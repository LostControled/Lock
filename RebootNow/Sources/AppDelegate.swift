import UIKit

@UIApplicationMain
final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        let window = UIWindow(frame: UIScreen.main.bounds)
        window.rootViewController = RebootHomeViewController()
        window.makeKeyAndVisible()
        self.window = window
        return true
    }
}

final class RebootHomeViewController: UIViewController {
    private let gradient = CAGradientLayer()

    override func viewDidLoad() {
        super.viewDidLoad()
        gradient.colors = [
            UIColor(red: 0.035, green: 0.075, blue: 0.16, alpha: 1).cgColor,
            UIColor(red: 0.055, green: 0.14, blue: 0.27, alpha: 1).cgColor,
            UIColor(red: 0.025, green: 0.055, blue: 0.12, alpha: 1).cgColor
        ]
        gradient.startPoint = CGPoint(x: 0.1, y: 0)
        gradient.endPoint = CGPoint(x: 0.9, y: 1)
        view.layer.insertSublayer(gradient, at: 0)

        let icon = UIImageView(image: UIImage(systemName: "arrow.clockwise"))
        icon.tintColor = .white
        icon.contentMode = .scaleAspectFit
        icon.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 58, weight: .medium)
        icon.translatesAutoresizingMaskIntoConstraints = false

        let plate = UIView()
        plate.translatesAutoresizingMaskIntoConstraints = false
        plate.backgroundColor = UIColor(red: 0.12, green: 0.48, blue: 0.78, alpha: 0.28)
        plate.layer.cornerRadius = 48
        plate.layer.borderWidth = 1
        plate.layer.borderColor = UIColor.white.withAlphaComponent(0.16).cgColor
        plate.layer.shadowColor = UIColor.systemBlue.cgColor
        plate.layer.shadowOpacity = 0.28
        plate.layer.shadowRadius = 24
        plate.layer.shadowOffset = CGSize(width: 0, height: 10)
        plate.addSubview(icon)

        let title = UILabel()
        title.text = "一键重启"
        title.textColor = .white
        title.font = .systemFont(ofSize: 30, weight: .bold)
        title.textAlignment = .center

        let subtitle = UILabel()
        subtitle.text = "快速重新启动你的设备"
        subtitle.textColor = UIColor.white.withAlphaComponent(0.62)
        subtitle.font = .systemFont(ofSize: 15)
        subtitle.textAlignment = .center

        let button = UIButton(type: .system)
        button.setTitle("重启设备", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.backgroundColor = UIColor(red: 0.12, green: 0.48, blue: 0.82, alpha: 1)
        button.layer.cornerRadius = 16
        button.layer.shadowColor = UIColor.systemBlue.cgColor
        button.layer.shadowOpacity = 0.25
        button.layer.shadowRadius = 14
        button.layer.shadowOffset = CGSize(width: 0, height: 6)
        button.addTarget(self, action: #selector(confirmReboot), for: .touchUpInside)

        let warning = UILabel()
        warning.text = "重启前请保存正在进行的工作"
        warning.textColor = UIColor.white.withAlphaComponent(0.48)
        warning.font = .systemFont(ofSize: 13)
        warning.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [plate, title, subtitle, button, warning])
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 18
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            plate.widthAnchor.constraint(equalToConstant: 112),
            plate.heightAnchor.constraint(equalToConstant: 112),
            plate.centerXAnchor.constraint(equalTo: stack.centerXAnchor),
            icon.widthAnchor.constraint(equalToConstant: 62),
            icon.heightAnchor.constraint(equalToConstant: 62),
            icon.centerXAnchor.constraint(equalTo: plate.centerXAnchor),
            icon.centerYAnchor.constraint(equalTo: plate.centerYAnchor),
            button.heightAnchor.constraint(equalToConstant: 54),
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 34),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -34)
        ])
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradient.frame = view.bounds
    }

    @objc private func confirmReboot() {
        let alert = UIAlertController(title: "确认重启设备？", message: "设备将立即重新启动。请先保存所有未完成的工作。", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "取消", style: .cancel))
        alert.addAction(UIAlertAction(title: "确认重启", style: .destructive) { [weak self] _ in
            self?.performReboot()
        })
        present(alert, animated: true)
    }

    private func performReboot() {
        DispatchQueue.global(qos: .userInitiated).async {
            let succeeded = DeviceController().rebootDevice()
            guard !succeeded else { return }
            DispatchQueue.main.async {
                let alert = UIAlertController(title: "无法启动重启", message: "重启组件未能正常启动，请检查是否通过 TrollStore 安装。", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "知道了", style: .default))
                self.present(alert, animated: true)
            }
        }
    }
}
