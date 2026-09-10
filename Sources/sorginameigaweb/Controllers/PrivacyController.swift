import Vapor

/// Serves the privacy policy page (`/privacidad`, `/en/privacy`) in both
/// languages. Not part of the main menu — linked from the footer and the
/// cookie-consent banner, like any legal page.
final class PrivacyController: RouteCollection, Sendable {
    func boot(routes: any RoutesBuilder) throws {
        routes.get("privacidad", use: spanish)
        routes.get("en", "privacy", use: english)
    }

    @Sendable func spanish(req: Request) async throws -> View { try await render(.esp, on: req) }
    @Sendable func english(req: Request) async throws -> View { try await render(.ing, on: req) }

    private func render(_ language: Language, on req: Request) async throws -> View {
        let translation = req.localization.translation(for: language)
        let layout = await PageLayout.build(
            for: language,
            spanishURL: "/privacidad",
            englishURL: "/en/privacy",
            pageTitle: translation.privacyPolicyTitle,
            pageDescription: translation.metaPrivacyPolicy,
            on: req
        )
        return try await req.view.render("privacy", PrivacyContext(layout: layout))
    }
}
