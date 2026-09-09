import Vapor

/// The site's public base URL (no trailing slash), used to build absolute
/// URLs for canonical links, hreflang alternates, Open Graph tags and the
/// sitemap. Defaults to production; override with `SITE_URL` for local
/// testing against a different origin.
enum SiteURL {
    static func fromEnvironment() -> String {
        Environment.get("SITE_URL") ?? "https://sorginameiga.com"
    }
}
