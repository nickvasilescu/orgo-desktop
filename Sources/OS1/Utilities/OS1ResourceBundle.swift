import Foundation

enum OS1ResourceBundle {
    private static let bundleName = "OS1_OS1.bundle"

    static let bundle: Bundle? = {
        for url in candidateURLs {
            if let bundle = Bundle(url: url) {
                return bundle
            }
        }
        return nil
    }()

    static var resourceURL: URL? {
        bundle?.resourceURL ?? bundle?.bundleURL
    }

    static func url(
        forResource name: String,
        withExtension ext: String?,
        subdirectory: String? = nil
    ) -> URL? {
        bundle?.url(forResource: name, withExtension: ext, subdirectory: subdirectory)
            ?? Bundle.main.url(forResource: name, withExtension: ext, subdirectory: subdirectory)
    }

    static var localizationBundles: [Bundle] {
        if let bundle {
            [.main, bundle]
        } else {
            [.main]
        }
    }

    private static var candidateURLs: [URL] {
        var urls: [URL] = []

        appendCandidate(Bundle.main.resourceURL?.appendingPathComponent(bundleName, isDirectory: true), to: &urls)
        appendCandidate(Bundle.main.bundleURL.appendingPathComponent("Contents/Resources/\(bundleName)", isDirectory: true), to: &urls)
        appendCandidate(Bundle.main.bundleURL.appendingPathComponent(bundleName, isDirectory: true), to: &urls)

        if let executableDirectory = Bundle.main.executableURL?.deletingLastPathComponent() {
            appendCandidate(executableDirectory.appendingPathComponent(bundleName, isDirectory: true), to: &urls)
            appendCandidate(executableDirectory.deletingLastPathComponent().appendingPathComponent(bundleName, isDirectory: true), to: &urls)
        }

        return urls
    }

    private static func appendCandidate(_ url: URL?, to urls: inout [URL]) {
        guard let url, !urls.contains(url) else { return }
        urls.append(url)
    }
}
