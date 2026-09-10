import Vapor

/// Provides the translated strings for each supported language.
///
/// Swift counterpart to the legacy `old_web/languajes/*.php` files (which
/// defined global variables per language). A single instance is created in
/// `configure(_:)` and reused across all requests.
final class LocalizationService: Sendable {
    private let spanish: Translation
    private let english: Translation

    init() {
        spanish = Translation(
            title: "Criadero Lhasa Apso",
            aboutUs: "¿Quiénes Somos?",
            males: "Machos",
            females: "Hembras",
            puppies: "Cachorros",
            gallery: "Galería Multimedia",
            links: "Links",
            contact: "Contactos",
            back: "Volver",
            close: "Cerrar",
            previous: "Anterior",
            next: "Siguiente",
            pedigree: "Pedigrí",
            totalOf: "La web ha recibido ",
            visitsSince: " visitas desde noviembre de 2013",
            credits: "Web desarrollada por Rural Code Labs",
            available: "Disponible",
            unavailable: "No Disponible",
            formTitle: "Formulario de Contacto",
            formText: "Puedes escribirnos por correo electrónico, llamarnos o contactar con nosotras vía WhatsApp.",
            formName: "Nombre",
            formEmail: "Correo",
            formPhone: "Teléfono",
            callAction: "Llamar",
            formSubject: "Asunto",
            formMessage: "Mensaje",
            formSend: "Enviar",
            noPuppies: "No hay cachorros disponibles en este momento.",
            noGalleries: "No hay galerías disponibles en este momento.",
            cookieText: "Usamos cookies de Google Analytics para medir las visitas. Puedes aceptarlas o rechazarlas.",
            cookieAccept: "Aceptar",
            cookieReject: "Rechazar",
            presentation: """
            <p>Hola:</p>
            <p>Somos Pilar Díaz y Estíbaliz Domínguez, propietarias del criadero de lhasa apso Sorgiña-Meiga. </p>
            <p>En el año 1994 nos introdujimos en este mundo de la cría y de las exposiciones de belleza con nuestros lhasas.</p>
            <p>No os vamos a dar la murga con nuestra historia como criadoras ni con la historia de nuestros perros. Os mostramos unas cuantas fotos de todos ellos y vosotros decidís: para nosotras siempre serán los mejores y los más guapos. </p>
            <p>P.D. El nombre Sorgiña-Meiga significa bruja-bruja, en euskera y en gallego. ¿Lo pilláis?</p>
            <p>Según el estándar de la raza, el carácter del lhasa es prudente y desconfiado con los extraños, aunque con los suyos es cariñoso, fiel y tranquilo. Es un perro alegre, muy seguro de sí mismo y poco ladrador, solo cuando tiene que avisar de algo extraño. </p>
            <p>Según nuestra experiencia, la gran mayoría cumple estas características, pero como siempre hay excepciones: en el criadero tenemos algunos que se van con cualquiera que les ponga una correa.</p>
            """,
            metaHome: "Criadero de lhasa apso Sorgiña-Meiga: conoce a nuestros perros, cachorros y galería de fotos y vídeos.",
            metaMales: "Machos lhasa apso del criadero Sorgiña-Meiga: fotos y pedigrí de 4 generaciones de cada perro.",
            metaFemales: "Hembras lhasa apso del criadero Sorgiña-Meiga: fotos y pedigrí de 4 generaciones de cada perra.",
            metaPuppies: "Cachorros de lhasa apso disponibles en el criadero Sorgiña-Meiga, con fotos y disponibilidad.",
            metaGallery: "Galería multimedia del criadero Sorgiña-Meiga: fotos y vídeos de nuestros lhasa apso.",
            metaContact: "Contacta con el criadero Sorgiña-Meiga por correo, teléfono o WhatsApp.",
            metaDogTemplate: "%@, lhasa apso del criadero Sorgiña-Meiga. Fotos y pedigrí de 4 generaciones.",
            privacyPolicyTitle: "Política de privacidad",
            metaPrivacyPolicy: "Política de privacidad y cookies del criadero Sorgiña-Meiga: qué datos recogemos y cómo gestionar tu consentimiento.",
            privacyPolicyContent: """
            <h2>Responsable del tratamiento</h2>
            <p>El responsable de este sitio web es Sorgiña-Meiga (Pilar Díaz y Estíbaliz Domínguez), criadero de lhasa apso. Para cualquier consulta relacionada con esta política de privacidad, puedes escribir a <a href="mailto:info@ruralcodelabs.com">info@ruralcodelabs.com</a>.</p>

            <h2>Qué datos recogemos</h2>
            <p>Esta web no tiene ningún formulario ni sistema de registro: no te pedimos ni almacenamos tu nombre, correo, teléfono ni ningún otro dato personal en ningún momento. La página de contacto solo muestra nuestros datos de contacto (email, teléfono, WhatsApp) para que nos escribas tú directamente, fuera de esta web.</p>
            <p>El único dato que se recoge es información estadística de uso, y solo si aceptas las cookies del banner que aparece al entrar.</p>

            <h2>Cookies y Google Analytics</h2>
            <p>Usamos Google Analytics 4, un servicio de analítica web de Google Ireland Limited, para saber cuánta gente visita la web, desde qué país, en qué dispositivo y qué páginas ve — nunca quién eres. Estas cookies solo se activan si pulsas "Aceptar" en el banner; si pulsas "Rechazar" o cierras el aviso sin aceptar, no se instala ninguna cookie de analítica.</p>
            <p>Las principales cookies que instala Google Analytics son <code>_ga</code> y <code>_ga_*</code>, con una duración de hasta 2 años. Puedes retirar tu consentimiento en cualquier momento borrando los datos de este sitio en tu navegador (cookies y almacenamiento local): al volver a entrar, el banner de cookies aparecerá de nuevo.</p>

            <h2>Base legal y finalidad</h2>
            <p>La base legal para el uso de estas cookies es tu consentimiento expreso (art. 6.1.a del RGPD), y la única finalidad es entender y mejorar el uso de la web. No usamos estos datos con fines publicitarios ni los cruzamos con ninguna otra fuente.</p>

            <h2>Destinatarios y transferencias internacionales</h2>
            <p>Los datos de analítica los procesa Google como encargada del tratamiento, y pueden transferirse a servidores en Estados Unidos. Google participa en el Data Privacy Framework UE-EE.UU., el marco que garantiza un nivel de protección adecuado para estas transferencias.</p>

            <h2>Conservación</h2>
            <p>Los datos de Google Analytics se conservan según la configuración por defecto de Google (actualmente 14 meses); pasado ese plazo se eliminan o anonimizan automáticamente.</p>

            <h2>Tus derechos</h2>
            <p>Puedes ejercer tus derechos de acceso, rectificación, supresión, oposición, limitación y portabilidad escribiendo a <a href="mailto:info@ruralcodelabs.com">info@ruralcodelabs.com</a>. También puedes gestionar o eliminar las cookies de analítica desde la configuración de tu navegador, y presentar una reclamación ante la Agencia Española de Protección de Datos (aepd.es) si lo consideras necesario.</p>

            <h2>Menores de edad</h2>
            <p>Esta web no está dirigida a menores de edad y no recogemos conscientemente datos de menores.</p>

            <h2>Cambios en esta política</h2>
            <p>Podemos actualizar este texto si cambia la forma en que usamos la web. Te recomendamos revisar esta página de vez en cuando.</p>
            """
        )

        english = Translation(
            title: "Lhasa Apso Kennel",
            aboutUs: "About Us",
            males: "Males",
            females: "Females",
            puppies: "Puppies",
            gallery: "Multimedia Gallery",
            links: "Links",
            contact: "Contact",
            back: "Return",
            close: "Close",
            previous: "Previous",
            next: "Next",
            pedigree: "Pedigree",
            totalOf: "The website has received ",
            visitsSince: " visits since November 2013",
            credits: "Web developed by Rural Code Labs",
            available: "Available",
            unavailable: "Unavailable",
            formTitle: "Contact Form",
            formText: "You can write us by email, call us or contact us through WhatsApp.",
            formName: "Name",
            formEmail: "E-mail",
            formPhone: "Phone",
            callAction: "Call",
            formSubject: "Subject",
            formMessage: "Message",
            formSend: "Send",
            noPuppies: "There are no puppies available at the moment.",
            noGalleries: "There are no galleries available at the moment.",
            cookieText: "We use Google Analytics cookies to measure visits. You can accept or reject them.",
            cookieAccept: "Accept",
            cookieReject: "Reject",
            presentation: """
            <p>Hello:</p>
            <p>We are Pilar Díaz and Estíbaliz Domínguez, owners of Sorgiña-Meiga, a lhasa apso kennel.</p>
            <p>In 1994 we entered the world of breeding and dog shows with our lhasas, but we don't want to bore you with our history as breeders, nor our dogs' stories. For us they will always be the prettiest and the best.</p>
            <p>Sorgiña-Meiga means witch-witch in Galician and Basque. Got it?</p>
            <p>According to the breed standard, Lhasas are prudent and suspicious with people they don't know, although they are cheerful, loyal and quiet with the people they know. They rarely bark, only when they have to warn about something unknown.</p>
            <p>Our experience is that most of them meet these standards, but there are exceptions. In our kennel we have some dogs you could take with you just by showing a dog leash!</p>
            """,
            metaHome: "Sorgiña-Meiga lhasa apso kennel: meet our dogs, puppies and photo/video gallery.",
            metaMales: "Male lhasa apsos from the Sorgiña-Meiga kennel: photos and a 4-generation pedigree for each dog.",
            metaFemales: "Female lhasa apsos from the Sorgiña-Meiga kennel: photos and a 4-generation pedigree for each dog.",
            metaPuppies: "Lhasa apso puppies available at the Sorgiña-Meiga kennel, with photos and availability.",
            metaGallery: "Multimedia gallery of the Sorgiña-Meiga kennel: photos and videos of our lhasa apsos.",
            metaContact: "Get in touch with the Sorgiña-Meiga kennel by email, phone or WhatsApp.",
            metaDogTemplate: "%@, a lhasa apso from the Sorgiña-Meiga kennel. Photos and a 4-generation pedigree.",
            privacyPolicyTitle: "Privacy Policy",
            metaPrivacyPolicy: "Privacy and cookie policy of the Sorgiña-Meiga kennel: what data we collect and how to manage your consent.",
            privacyPolicyContent: """
            <h2>Data controller</h2>
            <p>This website is run by Sorgiña-Meiga (Pilar Díaz and Estíbaliz Domínguez), a lhasa apso kennel. For any question about this privacy policy, please write to <a href="mailto:info@ruralcodelabs.com">info@ruralcodelabs.com</a>.</p>

            <h2>What data we collect</h2>
            <p>This website has no forms or sign-up of any kind: we never ask for or store your name, email, phone number or any other personal data. The contact page only shows our own contact details (email, phone, WhatsApp) so you can write to us directly, outside this website.</p>
            <p>The only data collected is anonymous usage statistics, and only if you accept the cookie banner shown when you arrive.</p>

            <h2>Cookies and Google Analytics</h2>
            <p>We use Google Analytics 4, a web analytics service by Google Ireland Limited, to know how many people visit the site, from which country, on what device and which pages they view — never who you are. These cookies are only activated if you click "Accept" on the banner; if you click "Reject" or close the banner without accepting, no analytics cookie is set.</p>
            <p>The main cookies set by Google Analytics are <code>_ga</code> and <code>_ga_*</code>, lasting up to 2 years. You can withdraw your consent at any time by clearing this site's data in your browser (cookies and local storage): the cookie banner will show again next time you visit.</p>

            <h2>Legal basis and purpose</h2>
            <p>The legal basis for these cookies is your explicit consent (GDPR art. 6.1.a), and their only purpose is to understand and improve the use of the site. We never use this data for advertising or combine it with any other source.</p>

            <h2>Recipients and international transfers</h2>
            <p>Analytics data is processed by Google as a data processor and may be transferred to servers in the United States. Google participates in the EU-U.S. Data Privacy Framework, which ensures an adequate level of protection for these transfers.</p>

            <h2>Retention</h2>
            <p>Google Analytics data is kept according to Google's default settings (currently 14 months); after that period it is automatically deleted or anonymized.</p>

            <h2>Your rights</h2>
            <p>You can exercise your rights of access, rectification, erasure, objection, restriction and portability by writing to <a href="mailto:info@ruralcodelabs.com">info@ruralcodelabs.com</a>. You can also manage or delete analytics cookies from your browser settings, and file a complaint with your local data protection authority if you consider it necessary.</p>

            <h2>Children</h2>
            <p>This website is not directed at children, and we do not knowingly collect data from minors.</p>

            <h2>Changes to this policy</h2>
            <p>We may update this text if the way we use the website changes. We recommend checking this page from time to time.</p>
            """
        )
    }

    /// Returns the strings for the requested language.
    func translation(for language: Language) -> Translation {
        switch language {
        case .esp: return spanish
        case .ing: return english
        }
    }
}

// MARK: - Application storage

extension Application {
    private struct LocalizationServiceKey: StorageKey {
        typealias Value = LocalizationService
    }

    /// The shared localization service. Set once in `configure(_:)`.
    var localization: LocalizationService {
        get {
            guard let service = storage[LocalizationServiceKey.self] else {
                fatalError("LocalizationService not configured. Set app.localization in configure(_:).")
            }
            return service
        }
        set { storage[LocalizationServiceKey.self] = newValue }
    }
}

extension Request {
    /// Convenience access to the shared localization service.
    var localization: LocalizationService { application.localization }
}
