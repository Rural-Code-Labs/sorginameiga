/// Builds the `sitemap.xml` body: the static pages in both languages plus
/// one entry per dog (the only content with its own detail URL — puppies
/// and galleries are only ever listed inline on their section page).
///
/// Pure and independent of Vapor/Fluent so it can be unit tested directly.
enum SitemapBuilder {
    /// Site-relative paths of every static public page, paired by language.
    static let staticPaths: [(spanish: String, english: String)] = [
        ("/", "/en"),
        ("/machos", "/en/males"),
        ("/hembras", "/en/females"),
        ("/cachorros", "/en/puppies"),
        ("/galeria", "/en/gallery"),
        ("/contacto", "/en/contact"),
        ("/privacidad", "/en/privacy"),
    ]

    static func build(dogIDs: [Int], siteURL: String) -> String {
        var paths: [String] = []
        for pair in staticPaths {
            paths.append(pair.spanish)
            paths.append(pair.english)
        }
        for id in dogIDs {
            paths.append("/perro/\(id)")
            paths.append("/en/dog/\(id)")
        }

        let urls = paths.map { path in
            "  <url><loc>\(siteURL)\(path)</loc></url>"
        }.joined(separator: "\n")

        return """
        <?xml version="1.0" encoding="UTF-8"?>
        <urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
        \(urls)
        </urlset>
        """
    }
}
