/// What the iOS 18 backport scales back on systems older than iOS 26, which in practice means older devices.
public enum BackportDevice {
    /// Whether to spare the device decorative work: continuous gradients, frequent background polling and large
    /// in-memory caches. False on iOS 26 and later, which keep the app's designed behavior.
    public static var prefersReducedEffects: Bool {
        if #available(iOS 26.0, *) {
            false
        } else {
            true
        }
    }
}
