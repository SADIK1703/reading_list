import 'models.dart';

/// Every user-visible string on the page lives in this file.
/// Later this moves to `data/showcase/*.json` (PLAN P1/P7).
abstract final class Profile {
  static const name = 'Sadık Şener';
  static const location = 'Kocaeli, Türkiye';
  static const email = 'sadiksnr1703@gmail.com';
  static const github = 'https://github.com/SADIK1703';
  static const linkedin = 'https://www.linkedin.com/in/sadik-sener';
}

abstract final class Ui {
  static const docTitle = Localized(
    'Sadık Şener — Kıdemli Mobil Mühendis',
    'Sadık Şener — Senior Mobile Engineer',
  );
  static const kicker = Localized(
    'Kıdemli Mobil Mühendis · Kocaeli',
    'Senior Mobile Engineer · Kocaeli',
  );

  /// `*…*` marks the word that gets the hand-drawn underline.
  static const tagline = Localized(
    'Hızlı, test edilebilir ve internetsiz de çalışan *Flutter* '
        'uygulamaları geliştiriyorum; mağaza yayınlarını da baştan sona '
        'ben alıyorum.',
    'I build production *Flutter* apps that are fast, testable and '
        'offline-friendly, and I take them all the way to both stores.',
  );

  static const aboutTitle = Localized('Hakkımda', 'About');
  static const skillsTitle = Localized('Yetkinlikler', 'Skills');
  static const experienceTitle = Localized('Deneyim', 'Experience');
  static const projectsTitle = Localized('Projeler', 'Projects');

  static const noteLocation = Localized('Konum', 'Based in');
  static const noteEducation = Localized('Eğitim', 'Education');
  static const education = Localized(
    'Ankara Üniversitesi, Bilgisayar / Yazılım Mühendisliği (Lisans), '
        '2018–2025. GANO: 3,51 / 4,00.',
    'Ankara University, B.Sc. Computer / Software Engineering, '
        '2018–2025, GPA 3.51/4.00',
  );

  static const github = Localized('GitHub', 'GitHub');
  static const linkedin = Localized('LinkedIn', 'LinkedIn');
  static const emailLabel = Localized('E-posta', 'Email');
  static const googlePlay = Localized('Google Play', 'Google Play');
  static const appStore = Localized('App Store', 'App Store');
  static const sourceCode = Localized('Kaynak kodu', 'Source code');

  static const footerLine = Localized(
    'Birlikte bir şeyler üretelim.',
    "Let's build something.",
  );
  static const footerNote = Localized(
    'Flutter ile yapıldı · 2026',
    'Built with Flutter · 2026',
  );

  static const toggleTheme = Localized('Temayı değiştir', 'Toggle theme');
  static const switchLang = Localized('Dili değiştir', 'Switch language');
}

const aboutParagraphs = [
  Localized(
    'Beş yılı aşkın süredir canlıda çalışan Flutter uygulamaları '
        'geliştiriyorum; fintech, sosyal medya, dijital güvenlik, kurumsal '
        'tedarik zinciri ve edtech alanlarında işler çıkardım. Native '
        'Android ve iOS tarafında da pratik deneyimim var; Google Play ve '
        'App Store süreçlerini baştan sona kendim yönettim.',
    "I'm a mobile engineer with five-plus years of production Flutter behind "
        'me, across fintech, social, digital safety, enterprise supply chain and '
        'edtech. Native Android and iOS release work sits alongside it, and '
        "I've owned Google Play and App Store releases end to end.",
  ),
  Localized(
    'Test etmesi rahat, kolay kolay patlamayan uygulamalar kurmayı '
        'seviyorum: Clean Architecture, Riverpod, offline-first akışlar ve '
        "sayılarla konuşan performans işleri. Voco'da oturum başına çökme "
        "ve hata oranını %22'den %3'e çektim; açılış ve render sürelerini de "
        'yarıdan fazla kısalttım.',
    'I like apps that are easy to test and hard to break: Clean Architecture, '
        'Riverpod, offline-first data flows, and performance work I can put a '
        'number on. At Voco the session crash and error rate went from 22% to '
        '3%, and startup and render time improved by more than 50%.',
  ),
  Localized(
    'Küçük ekipler yönettim, CI/CD hatları kurdum. Bir yerde aksaklık '
        'olduğunda önce belirtiyi susturmaya değil, asıl nedeni bulmaya '
        'bakarım.',
    "I've led small teams and built CI/CD pipelines, and when something "
        'breaks I look for the root cause before the symptom.',
  ),
];

const skillGroups = [
  SkillGroup(Localized('Mobil ve native platformlar', 'Mobile & native'), [
    'Flutter*',
    'Dart*',
    'Android (Kotlin/Java)*',
    'iOS Deployment',
    'Google Play & App Store Publishing*',
    'Responsive & Adaptive UI',
    'Render & Frame-Rate Optimization*',
    'WebView Scripting',
    'Biometric & Secure-Storage Integrations',
    'UX Engineering',
    '.NET (foundational)',
  ]),
  SkillGroup(Localized('State yönetimi', 'State management'), [
    'Riverpod*',
    'Provider*',
    'GetX',
    'MobX',
    'Reactive Streams & Futures',
  ]),
  SkillGroup(
    Localized('Mimari ve tasarım desenleri', 'Architecture & patterns'),
    [
      'Clean Architecture*',
      'Feature-First*',
      'Repository Pattern*',
      'Chain of Responsibility',
      'MVVM',
      'MVC',
      'SOLID*',
      'KISS',
      'DRY',
      'Separation of Concerns',
      'Dependency Injection',
      'Root-Cause Analysis',
    ],
  ),
  SkillGroup(Localized('Kalite, test ve DevOps', 'Quality, testing & DevOps'), [
    'TDD*',
    'Unit & Widget Testing*',
    'Code Review',
    'Linting & Static Analysis',
    'Swagger-Based API Contract Validation',
    'CI/CD (GitHub Actions, Firebase App Distribution)*',
    'Docker',
    'Kubernetes (fundamentals)',
    'Sentry',
    'Crashlytics*',
  ]),
  SkillGroup(Localized('Ağ, veri ve güvenlik', 'Networking, data & security'), [
    'RESTful APIs*',
    'HTTP',
    'Real-Time WebSockets*',
    'Multi-Layer HTTP Caching*',
    'Offline-First Architecture*',
    'Hive',
    'Secure Storage',
    'JWT Refresh Flows',
    'Backend-Driven Security Policies (Biometric, OTP, JWT)',
  ]),
  SkillGroup(Localized('Bulut ve entegrasyonlar', 'Cloud & integrations'), [
    'Firebase (Auth, Cloud Storage, Crashlytics, Analytics)*',
    'Google reCAPTCHA',
    'Stripe*',
    'UXCam',
    'Facebook App Events',
    'AWS Amplify (hands-on experimentation)',
  ]),
];

const experiences = [
  Experience(
    company: 'Voco Teknoloji A.Ş.',
    role: Localized(
      'Mobil Uygulama Geliştirici (Flutter, uçtan uca sorumlu)',
      'Mobile Application Developer (Flutter, end-to-end ownership)',
    ),
    period: Localized('Ara 2025 – Kas 2026', 'Dec 2025 – Nov 2026'),
    place: Localized('Ankara, Türkiye', 'Ankara, Türkiye'),
    summary: Localized(
      'Bir sosyal medya uygulamasının mobil tarafını baştan sona üstlendim; '
          'eski kodu toparlamaktan mimariyi sıfırdan kurmaya kadar her '
          'adımda yer aldım.',
      'Led mobile engineering for a social media app, from legacy refactor to '
          'a ground-up architectural redesign.',
    ),
    bullets: [
      Localized(
        'Uygulamayı Clean Architecture, Feature-First yapı, Repository '
            'deseni ve Riverpod ile sıfırdan yeniden kurguladım.',
        'Rewrote the app on Clean Architecture, Feature-First structure, the '
            'Repository pattern and Riverpod.',
      ),
      Localized(
        "Oturum başına çökme ve hata oranını %22'den %3'e indirdim; açılış ve "
            "ekran çizim sürelerini de %50'nin üzerinde iyileştirdim.",
        'Cut the session crash and error rate from 22% to 3% and improved '
            'startup and render time by more than 50%.',
      ),
    ],
  ),
  Experience(
    company: 'Nutcracker Solutions Inc.',
    role: Localized(
      'Mobil Uygulama Geliştirici (Flutter)',
      'Mobile Application Developer (Flutter)',
    ),
    period: Localized('Oca 2024 – Nis 2025', 'Jan 2024 – Apr 2025'),
    place: Localized('Houston, Texas (uzaktan)', 'Houston, Texas (remote)'),
    summary: Localized(
      'Çok platformlu bir ebeveyn kontrolü ve dijital güvenlik uygulamasında '
          'temel özellikleri ve zayıf bağlantıda bile kopmayan istemci–sunucu '
          'akışını geliştirdim.',
      'Core features and resilient client–server data flows for a '
          'cross-platform parental control and digital safety app.',
    ),
    bullets: [
      Localized(
        'Backend ekibiyle birlikte tasarladığımız offline-first çok '
            'katmanlı HTTP önbelleği sayesinde istek sayısını azalttım ve '
            'ekran geçişlerini hızlandırdım.',
        'Offline-first, multi-layer HTTP cache coordinated with the backend; '
            'fewer requests and faster page transitions.',
      ),
      Localized(
        'HTTP ve WebSocket kanallarını Chain of Responsibility deseniyle '
            'kurdum; biyometrik giriş, OTP, JWT yenileme ve Stripe abonelik '
            'akışlarını hayata geçirdim.',
        'HTTP and WebSocket channels structured with Chain of Responsibility; '
            'biometrics, OTP, JWT refresh and Stripe subscriptions.',
      ),
    ],
  ),
  Experience(
    company: 'Appcent',
    role: Localized(
      'Mobil Uygulama Geliştirici',
      'Mobile Application Developer',
    ),
    period: Localized('Nis 2023 – Ara 2023', 'Apr 2023 – Dec 2023'),
    place: Localized('İstanbul, Türkiye', 'Istanbul, Türkiye'),
    summary: Localized(
      'Gulf Bank mobil bankacılık uygulaması ve iki kurumsal tedarik zinciri '
          'uygulamasında çalıştım.',
      'Gulf Bank mobile banking plus two enterprise supply chain apps.',
    ),
    bullets: [
      Localized(
        'Sıkı güvenlik ve veri bütünlüğü gereklerine uygun, bankacılık '
            'seviyesinde özellikler geliştirdim. Biyometrik doğrulama, OTP ve '
            "JWT yaşam döngüsü backend'deki politikalara göre yönetiliyordu; "
            'böylece yeni bir mobil sürüm çıkmadan güvenlik seviyesi '
            'güncellenebiliyordu.',
        'Banking-grade features under strict security and data-integrity '
            'requirements; biometric login, OTP and JWT lifecycle driven by '
            'backend-defined policies, so protection could change without a '
            'client release.',
      ),
      Localized(
        'CI/CD sürecine Swagger tabanlı bir sözleşme kontrolü ekledim; '
            'istemci modellerini backend sözleşmesiyle kıyaslayıp haber '
            'verilmeden değişen API\'leri yayın öncesi ortak Slack '
            'kanalına düşürüyordu.',
        'A Swagger-based check in CI/CD validated client models against the '
            'backend contract and reported undisclosed API changes to a shared '
            'Slack group before release.',
      ),
    ],
  ),
  Experience(
    company: 'Unication Eğitim A.Ş.',
    role: Localized(
      'Mobil Uygulama Geliştirici ve Takım Lideri',
      'Mobile Application Developer & Team Lead',
    ),
    period: Localized('Haz 2021 – Mar 2023', 'Jun 2021 – Mar 2023'),
    place: Localized('İstanbul, Türkiye', 'Istanbul, Türkiye'),
    summary: Localized(
      "Yükseköğretim platformu PingPong University'nin mobil mimarisini "
          'kurdum ve geliştirme sürecini yönettim.',
      'Architected and led mobile development for PingPong University, a '
          'large higher-education platform.',
    ),
    bullets: [
      Localized(
        'Proje iskeletini, dependency injection yapısını ve kod standartlarını '
            'ilk günden oturttum; ekibe mentorluk yaptım ve sprintleri '
            'yönettim.',
        'Set up the project structure, dependency injection and Clean Code '
            'standards from day one; mentored developers and ran sprints.',
      ),
      Localized(
        'CI/CD hatlarını kurdum. Google Play ve App Store yayınları, çoklu '
            'dil desteği, REST entegrasyonları ile fotoğraf çekme, kırpma ve '
            'yükleme akışı benden soruluyordu.',
        'Built the CI/CD pipelines and owned Google Play and App Store '
            'releases, localization, REST integrations and the media '
            'capture/crop/upload pipeline.',
      ),
    ],
  ),
  Experience(
    company: 'Bikodlab',
    role: Localized(
      'Freelance Flutter Geliştirici',
      'Freelance Flutter Developer',
    ),
    period: Localized('Ara 2020 – Ara 2022', 'Dec 2020 – Dec 2022'),
    place: Localized('Uzaktan', 'Remote'),
    summary: Localized(
      'Eğitim ve restoran otomasyonu alanlarında canlıya çıkan birkaç Flutter '
          'projesi teslim ettim.',
      'Delivered several production Flutter apps for education and restaurant '
          'automation.',
    ),
    bullets: [
      Localized(
        'Arayüz geliştirmeden REST entegrasyonuna, state yönetiminden '
            'mağaza yayınına kadar tüm süreci uçtan uca yürüttüm.',
        'UI/UX implementation, REST integration, state management and '
            'deployment, end to end.',
      ),
    ],
  ),
];

const projects = [
  Project(
    name: 'Reading List',
    note: Localized(
      'öne çıkan proje · yakında canlı demo',
      'featured · live here soon',
    ),
    description: Localized(
      'Çevrimdışı da çalışan, açık geliştirdiğim bir okuma listesi: Flutter, '
          'Riverpod, Drift ve ufak bir .NET API. Bu sayfada çalışan halini '
          'doğrudan kaynak koduyla yan yana göstereceğim.',
      'An offline-first reading list built in the open: Flutter, Riverpod, '
          'Drift and a small .NET API. This page will embed the running app '
          'next to its own source.',
    ),
    tech: ['Flutter', 'Riverpod', 'Drift', '.NET'],
    links: [
      SiteLink(Ui.sourceCode, 'https://github.com/SADIK1703/reading_list'),
    ],
  ),
  Project(
    name: 'Voco',
    description: Localized(
      'Sosyal medya uygulaması. Clean Architecture ve Riverpod ile baştan '
          "yazıldı; çökme ve hata oranı %22'den %3'e indi.",
      'Social media app, rewritten from the ground up with Clean Architecture '
          'and Riverpod; crash and error rate down from 22% to 3%.',
    ),
    tech: ['Flutter', 'Riverpod', 'Clean Architecture', 'CI/CD'],
    links: [
      SiteLink(
        Ui.googlePlay,
        'https://play.google.com/store/apps/details?id=com.vocoapp.com',
      ),
      SiteLink(Ui.appStore, 'https://apps.apple.com/us/app/id1576261314'),
    ],
  ),
  Project(
    name: 'Gulf Bank Mobile Banking',
    description: Localized(
      'Uluslararası mobil bankacılık uygulaması. Yüksek güvenilirlik '
          'gerektiren finansal akışlar ve backend politikalarıyla yönetilen '
          'güvenlik katmanı üzerinde çalıştım (Appcent).',
      'International mobile banking app; high-reliability financial features '
          'and a security layer driven by backend policies (at Appcent).',
    ),
    tech: ['Flutter', 'Riverpod', 'Hive', 'Sentry'],
    links: [
      SiteLink(
        Ui.googlePlay,
        'https://play.google.com/store/apps/details?id=com.ofss.gbkprodret',
      ),
      SiteLink(
        Ui.appStore,
        'https://apps.apple.com/us/app/gulf-bank-mobile-banking/id1577206679',
      ),
    ],
  ),
  Project(
    name: 'PingPong University',
    description: Localized(
      'Büyük ölçekli yükseköğretim platformu. Mimariyi ve CI/CD hatlarını '
          'kurdum, mağaza çıkışlarını yürüttüm ve ekibi yönettim '
          '(Unication).',
      'Large-scale higher-education platform; I set up the architecture and '
          'CI/CD, ran store releases and led the team (at Unication).',
    ),
    tech: ['Flutter', 'Clean Architecture', 'REST', 'Localization'],
    links: [
      SiteLink(
        Ui.googlePlay,
        'https://play.google.com/store/apps/details?id=university.unication.pingpong',
      ),
      SiteLink(
        Ui.appStore,
        'https://apps.apple.com/us/app/pingponguniversity/id1586608134',
      ),
    ],
  ),
  Project(
    name: 'Nutcracker',
    description: Localized(
      'Ebeveyn kontrolü ve dijital güvenlik uygulaması: offline-first çok '
          'katmanlı HTTP önbelleği, HTTP + WebSocket, biyometrik doğrulama, '
          'OTP ve Stripe.',
      'Parental control and digital safety app: offline-first multi-layer HTTP '
          'cache, HTTP + WebSocket, biometrics, OTP and Stripe.',
    ),
    tech: ['Flutter', 'WebSocket', 'Stripe', 'Crashlytics'],
  ),
];
