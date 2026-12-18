import UIKit
import Capacitor

/// Bridge view controller for GreetForge. Registers the app-local
/// GreetForgeBridgePlugin plugin before the page loads.
class ViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(GreetForgeBridgePlugin())
    }
}
