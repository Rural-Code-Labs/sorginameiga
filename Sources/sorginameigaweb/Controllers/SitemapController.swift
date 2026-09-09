import Fluent
import Vapor

/// Serves `/sitemap.xml` (phase 16 — SEO): every static public page in both
/// languages, plus one entry per dog.
final class SitemapController: RouteCollection, Sendable {
    func boot(routes: any RoutesBuilder) throws {
        routes.get("sitemap.xml", use: sitemap)
    }

    @Sendable func sitemap(req: Request) async throws -> Response {
        let dogIDs = try await Dog.query(on: req.db).all().compactMap(\.id)
        let xml = SitemapBuilder.build(dogIDs: dogIDs, siteURL: SiteURL.fromEnvironment())
        var headers = HTTPHeaders()
        headers.contentType = HTTPMediaType(type: "application", subType: "xml", parameters: ["charset": "utf-8"])
        return Response(status: .ok, headers: headers, body: .init(string: xml))
    }
}
