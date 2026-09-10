/// A navigation menu entry (label + destination URL).
struct MenuItem: Encodable {
    let label: String
    let url: String
}

/// Per-page SEO metadata, resolved to absolute URLs by `PageLayout.build`
/// so templates never need to concatenate strings.
struct SEOContext: Encodable {
    let title: String
    let description: String
    let canonicalURL: String
    let ogImageURL: String
}

/// Context shared by every page through the Leaf layout (`base` + partials).
///
/// Carries the current language, the language-switcher targets (which preserve
/// the current page), the localized menu, the footer visit count and the
/// translated strings. Each page context embeds one of these as `layout`.
struct LayoutContext: Encodable {
    /// Value for the HTML `lang` attribute ("es" / "en").
    let lang: String
    /// URL of the current page in Spanish (target of the "esp" flag).
    let spanishURL: String
    /// URL of the current page in English (target of the "ing" flag).
    let englishURL: String
    /// Localized navigation menu.
    let menu: [MenuItem]
    /// Total visit count for the footer, or `nil` if the counter is unavailable.
    let visitCount: Int?
    /// Social media profile links shown in the header.
    let social: SocialLinks
    /// Google Analytics configuration (disabled unless `GA_MEASUREMENT_ID` is set).
    let analytics: Analytics
    /// Translated strings for the current language.
    let t: Translation
    /// The site's public base URL (no trailing slash).
    let siteURL: String
    /// Per-page title/description/canonical/OG image, already resolved to absolute URLs.
    let seo: SEOContext
    /// Absolute URL of the Spanish version of this page (for `hreflang`).
    let alternateSpanishURL: String
    /// Absolute URL of the English version of this page (for `hreflang`).
    let alternateEnglishURL: String
    /// Kennel contact email, for the sitewide JSON-LD block.
    let businessEmail: String
    /// Kennel contact phone, for the sitewide JSON-LD block.
    let businessPhone: String
    /// URL of the privacy policy in the current language (footer + cookie banner).
    let privacyURL: String
}
