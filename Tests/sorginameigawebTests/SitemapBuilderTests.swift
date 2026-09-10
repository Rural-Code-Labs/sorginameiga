@testable import sorginameigaweb
import Foundation
import Testing

@Suite("SitemapBuilder")
struct SitemapBuilderTests {
    @Test("Includes every static page in both languages plus two entries per dog")
    func urlCount() {
        let xml = SitemapBuilder.build(dogIDs: [1, 2, 3], siteURL: "https://example.com")
        let expectedURLCount = SitemapBuilder.staticPaths.count * 2 + 3 * 2
        #expect(xml.components(separatedBy: "<url>").count - 1 == expectedURLCount)
    }

    @Test("Static pages use the absolute site URL")
    func staticPages() {
        let xml = SitemapBuilder.build(dogIDs: [], siteURL: "https://example.com")
        #expect(xml.contains("<loc>https://example.com/</loc>"))
        #expect(xml.contains("<loc>https://example.com/en</loc>"))
        #expect(xml.contains("<loc>https://example.com/machos</loc>"))
        #expect(xml.contains("<loc>https://example.com/en/gallery</loc>"))
        #expect(xml.contains("<loc>https://example.com/privacidad</loc>"))
        #expect(xml.contains("<loc>https://example.com/en/privacy</loc>"))
    }

    @Test("Each dog gets a Spanish and an English detail URL")
    func dogPages() {
        let xml = SitemapBuilder.build(dogIDs: [22], siteURL: "https://example.com")
        #expect(xml.contains("<loc>https://example.com/perro/22</loc>"))
        #expect(xml.contains("<loc>https://example.com/en/dog/22</loc>"))
    }

    @Test("No dogs still produces a valid sitemap with only static pages")
    func noDogs() {
        let xml = SitemapBuilder.build(dogIDs: [], siteURL: "https://example.com")
        #expect(xml.hasPrefix("<?xml"))
        #expect(xml.contains("<urlset"))
        #expect(!xml.contains("/perro/"))
    }
}
