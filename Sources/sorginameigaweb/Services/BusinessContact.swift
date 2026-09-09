/// The kennel's contact details (language-independent), shared by the
/// contact page and the sitewide JSON-LD `Organization` block.
struct BusinessContact {
    let email: String
    let phones: [String]

    static let shared = BusinessContact(
        email: "sorginameiga@hotmail.com",
        phones: ["696 214 610", "629 088 980"]
    )
}
