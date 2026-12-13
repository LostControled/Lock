import UIKit

@UIApplicationMain
final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        let window = UIWindow(frame: UIScreen.main.bounds)
        let root = UIViewController()
        root.view.backgroundColor = .black
        window.rootViewController = root
        window.makeKeyAndVisible()
        self.window = window

        // Launching the app from its icon invokes the RebootTools 1.2.1 root-helper path.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            let succeeded = DeviceController().rebootDevice()
            if !succeeded {
                NSLog("[RebootNow] Reboot helper could not be launched.")
            }
        }
        return true
    }
}
