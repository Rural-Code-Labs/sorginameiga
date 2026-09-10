import Fluent
import Vapor

func routes(_ app: Application) throws {
    // 301 redirects from the legacy .php URLs.
    try app.register(collection: LegacyRedirectController())

    // Public site.
    try app.register(collection: HomeController())
    try app.register(collection: DogController())
    try app.register(collection: GalleryController())
    try app.register(collection: PuppyController())
    try app.register(collection: ContactController())
    try app.register(collection: PrivacyController())
    try app.register(collection: SitemapController())

    // Admin: auth + dashboard.
    try app.register(collection: AdminController())

    // Admin: protected CRUD sections (session + redirect-to-login guard).
    let admin = app.grouped("admin").grouped(
        Admin.sessionAuthenticator(),
        Admin.redirectMiddleware(path: "/admin/login")
    )
    try admin.register(collection: AdminDogController())
    try admin.register(collection: AdminPuppyController())
    try admin.register(collection: AdminGalleryController())
    try admin.register(collection: AdminPhotoController())
    try admin.register(collection: AdminStatsController())
}
