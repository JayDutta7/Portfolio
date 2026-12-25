import '../domain/models/profile_models.dart';
import '../presentation/viewmodels/locale_viewmodel.dart';

class ProfileData {
  ProfileData._();

  static const String name = 'Jayajit Dutta';
  static const String phone = '+91 7980726164';
  static const String email = 'jayajitdutta7@gmail.com';
  static const String linkedInUrl = 'https://www.linkedin.com/in/jayajit-dutta-7124b9125/';
  static const String githubUrl = 'https://github.com/JayDutta7';
  static const String profilePicture = 'assets/images/picture.jpg';
  static const String resumeAssetPath = 'assets/resume/Jayajit_Dutta_CV.pdf';
  static const String resumeDownloadFileName = 'Jayajit_Dutta_CV.pdf';
  static const String releaseApkAssetPath = 'assets/apk/JayajitDutta_Portfolio.apk';
  static const String releaseApkFileName = 'JayajitDutta_Portfolio.apk';

  static Profile getProfile(AppLanguage language) {
    switch (language) {
      case AppLanguage.bengali:
        return _bengaliProfile;
      case AppLanguage.hindi:
        return _hindiProfile;
      case AppLanguage.english:
        return _englishProfile;
    }
  }

  // 9 Verified Enterprise & Client Projects + 4 Personal R&D Projects synced with Jayajit_Dutta_CV.pdf
  static const List<Project> _verifiedProjects = [
    // 1. Shyam Steel - Ghareka PMT
    Project(
      title: 'Ghareka PMT',
      period: '2025 – Present',
      company: 'Shyam Steel Industries Ltd.',
      category: ProjectCategory.shyamSteel,
      stackSummary: 'Native Android · Kotlin · Jetpack Compose · MVVM · Room · Retrofit',
      techStack: [
        'Android SDK',
        'Kotlin',
        'Jetpack Compose',
        'MVVM',
        'Room DB',
        'Retrofit',
        'Coroutines & Flow',
        'Background GPS',
      ],
      overview:
          'Enterprise field CRM for project site check-ins, automated check-outs, continuous background GPS tracking, and daily attendance synchronization (pmt.ghareka.com).',
      myRole:
          'Native Android Developer owning Jetpack Compose UI development, MVVM architecture, offline-first Room persistence, and continuous background GPS/attendance synchronization.',
      problemScope:
          'Field teams managing active construction project sites needed a reliable native Android CRM to record site check-ins, automate check-outs, track field movement continuously via GPS, and keep daily attendance synchronized across intermittent network conditions.',
      technicalArchitecture:
          'Modern Native Android architecture built with Kotlin, Jetpack Compose, and MVVM. Uses Room DB for reliable local persistence, Retrofit for RESTful API communication, and background location tracking pipelines for continuous GPS telemetry and attendance synchronization.',
      hardChallenges:
          'Maintaining dependable continuous background GPS tracking, automated check-out triggers, and daily attendance sync without disrupting field usability or losing pending site logs across low-connectivity project sites.',
      quantifiableImpact:
          'Delivered live web and mobile field CRM operations (pmt.ghareka.com), streamlining site check-ins, automated check-outs, and daily attendance synchronization for enterprise field teams.',
      platforms: ['Android'],
      screenshotUrl: 'assets/images/ghareka_pmt.jpeg',
      links: [
        ProjectLink(
          label: 'pmt.ghareka.com',
          url: 'https://pmt.ghareka.com',
          type: ProjectLinkType.web,
        ),
      ],
    ),

    // 2. Shyam Steel - Ghareka Consumer App
    Project(
      title: 'Ghareka Consumer App',
      period: '2025 – Present',
      company: 'Shyam Steel Industries Ltd.',
      category: ProjectCategory.shyamSteel,
      stackSummary: 'Flutter · Dart · Riverpod · MVVM · REST APIs · Firebase',
      techStack: [
        'Flutter',
        'Dart',
        'Riverpod',
        'MVVM',
        'REST APIs',
        'Firebase',
      ],
      overview:
          'End-to-end cross-platform home construction tracking mobile app providing real-time progress updates and milestone timelines for homeowners on Google Play Store and Apple App Store.',
      myRole:
          'Flutter Developer responsible for cross-platform Android & iOS development, Riverpod state management, MVVM architecture, REST API integration, and Firebase services.',
      problemScope:
          'Homeowners lacked clear, real-time visibility into construction stages and project timelines. The product needed a responsive cross-platform mobile experience delivering timely progress updates and structured milestone tracking.',
      technicalArchitecture:
          'Cross-platform Flutter application using Dart, Riverpod state management, and MVVM architecture. Connected to backend services through REST APIs with Firebase integration for real-time updates and notifications across Android and iOS.',
      hardChallenges:
          'Keeping milestone timelines and real-time construction progress states consistent across Android and iOS while presenting complex multi-stage project updates through a clean, intuitive homeowner interface.',
      quantifiableImpact:
          'Published and actively maintained on both Google Play Store and Apple App Store, giving homeowners real-time construction progress visibility and milestone tracking from a single Flutter codebase.',
      platforms: ['Android', 'iOS'],
      screenshotUrl: 'assets/images/ghareka.jpeg',
      links: [
        ProjectLink(
          label: 'Play Store',
          url: 'https://play.google.com/store/apps/details?id=com.ghreka.consumerapp',
          type: ProjectLinkType.playStore,
        ),
        ProjectLink(
          label: 'App Store',
          url: 'https://apps.apple.com/app/id6467111338',
          type: ProjectLinkType.appStore,
        ),
      ],
    ),

    // 3. Shyam Steel - Pariwar App
    Project(
      title: 'Pariwar App',
      period: '2024 – 2025',
      company: 'Shyam Steel Industries Ltd.',
      category: ProjectCategory.shyamSteel,
      stackSummary: 'Flutter · Dart · Riverpod · MVVM · REST APIs · Firebase Push Notifications',
      techStack: [
        'Flutter',
        'Dart',
        'Riverpod',
        'MVVM',
        'REST APIs',
        'Firebase Push Notifications',
        'Barcode & QR Scanning',
      ],
      overview:
          'Multi-tier distributor and dealer collaboration app written in Flutter with Riverpod, enabling live inventory management, order placement, loyalty reward point tracking, and barcode & QR coupon scanning on Play Store and App Store.',
      myRole:
          'Flutter Developer delivering cross-platform distributor and dealer workflows with Riverpod state management, MVVM architecture, REST API integrations, push notifications, and barcode & QR reward scanning.',
      problemScope:
          'Distributors, dealers, and trade partners across multiple tiers needed a unified mobile platform to monitor live inventory, place orders smoothly, track loyalty reward points, and redeem product coupons reliably.',
      technicalArchitecture:
          'Built with Flutter and Dart following MVVM architecture and Riverpod state management. Integrates REST APIs for inventory, order, and loyalty workflows, Firebase Push Notifications for real-time updates, and barcode & QR scanning for trade partner reward participation.',
      hardChallenges:
          'Coordinating multi-tier distributor and dealer workflows, live inventory state updates, order placements, and barcode & QR coupon scanning seamlessly across Android and iOS devices.',
      quantifiableImpact:
          'Achieved a 4.5★ rating with 5K+ downloads across Google Play Store and Apple App Store, streamlining live inventory tracking, order placement, and loyalty reward engagement.',
      platforms: ['Android', 'iOS'],
      screenshotUrl: 'assets/images/pariwar.webp',
      links: [
        ProjectLink(
          label: 'Play Store',
          url: 'https://play.google.com/store/apps/details?id=com.shyamsteel.pariwar',
          type: ProjectLinkType.playStore,
        ),
        ProjectLink(
          label: 'App Store',
          url: 'https://apps.apple.com/app/id1635952518',
          type: ProjectLinkType.appStore,
        ),
      ],
    ),

    // 4. Shyam Steel - Buildistan
    Project(
      title: 'Buildistan',
      period: '2023 – Present',
      company: 'Shyam Steel Industries Ltd.',
      category: ProjectCategory.shyamSteel,
      stackSummary: 'Flutter · Dart · BLoC · REST APIs · Firebase Push · sqflite · Easebuzz Payment Gateway',
      techStack: [
        'Flutter',
        'Dart',
        'BLoC',
        'REST APIs',
        'Firebase Push Notifications',
        'sqflite',
        'Easebuzz Payment Gateway',
        'Clean Architecture',
      ],
      overview:
          'B2B procurement marketplace connecting buyers and sellers for streamlined trade management across Android and iOS, backed by BLoC architecture, local sqflite persistence, push notifications, and Easebuzz payment integration.',
      myRole:
          'Flutter Developer building cross-platform buyer and seller marketplace workflows, BLoC state management, REST API integrations, sqflite local storage, and Easebuzz payment gateway checkout.',
      problemScope:
          'B2B construction buyers and sellers needed a streamlined mobile marketplace to manage product procurement, trade communication, order state updates, local cart persistence, and secure digital payments across Android and iOS.',
      technicalArchitecture:
          'Flutter application structured with BLoC and Clean Architecture principles. Combines REST APIs for marketplace catalogs and trade workflows, sqflite for local data persistence, Firebase Push Notifications for real-time order alerts, and Easebuzz Payment Gateway for secure transactions.',
      hardChallenges:
          'Managing asynchronous multi-step B2B procurement flows and Easebuzz payment gateway callbacks without state drift, while keeping local sqflite data and remote order statuses synchronized reliably.',
      quantifiableImpact:
          'Reached 5K+ downloads across Google Play Store and Apple App Store, streamlining B2B buyer-seller procurement and digital trade payments on a unified cross-platform codebase.',
      platforms: ['Android', 'iOS'],
      screenshotUrl: 'assets/images/buildistan.jpeg',
      links: [
        ProjectLink(
          label: 'Play Store',
          url: 'https://play.google.com/store/apps/details?id=com.buildistan.b2b',
          type: ProjectLinkType.playStore,
        ),
        ProjectLink(
          label: 'App Store',
          url: 'https://apps.apple.com/app/id6472875216',
          type: ProjectLinkType.appStore,
        ),
      ],
    ),

    // 5. Shyam Steel - Retail CRM
    Project(
      title: 'Retail CRM',
      period: '2021 – 2024',
      company: 'Shyam Steel Industries Ltd.',
      category: ProjectCategory.shyamSteel,
      stackSummary: 'Native Android · Kotlin · MVVM · Clean Architecture · Room · Retrofit · Offline-First Sync',
      techStack: [
        'Android SDK',
        'Kotlin',
        'MVVM',
        'Clean Architecture',
        'Room DB',
        'Retrofit',
        'Offline-First Sync',
        'RxJava',
        'GPS Location Services',
      ],
      overview:
          'Full-scale offline-first retail field management app featuring local data caching, bidirectional synchronization, dealer check-ins, and GPS workflow automation.',
      myRole:
          'Senior Android Developer responsible for Kotlin MVVM & Clean Architecture, Room local caching, bidirectional offline-first sync with Retrofit, dealer check-ins, and GPS workflow automation.',
      problemScope:
          'Field retail teams working across low-connectivity territories required dependable mobile workflows for dealer check-ins, visit tracking, and field operations without losing updates when offline.',
      technicalArchitecture:
          'Native Android application written in Kotlin using MVVM and Clean Architecture. Room DB provides local data caching with bidirectional synchronization to backend REST APIs via Retrofit, paired with GPS location workflow automation.',
      hardChallenges:
          'Ensuring reliable bidirectional synchronization between locally cached Room records and remote backend APIs across intermittent rural connectivity while keeping background GPS workflows responsive and maintainable.',
      quantifiableImpact:
          'Modernized field retail operations with full offline-first reliability, automated dealer check-ins, and dependable bidirectional data sync across diverse Android devices.',
      platforms: ['Android'],
      screenshotUrl: 'assets/images/crm.jpeg',
    ),

    // 6. DCC Services - DrLife
    Project(
      title: 'DrLife',
      period: 'Jan 2020 – Sep 2020',
      company: 'DCC Services Pvt. Ltd.',
      category: ProjectCategory.clientSolutions,
      stackSummary: 'Native Android · Java · Android SDK · REST APIs · SQLite',
      techStack: [
        'Android SDK',
        'Java',
        'REST APIs',
        'SQLite',
      ],
      overview:
          'Customized healthcare and medical services Android application enabling appointment booking, patient record management, intuitive navigation, and responsive layout rendering.',
      myRole:
          'Android Developer (Associate Consultant) collaborating with product managers to deliver reliable UI components, appointment and patient-record workflows, REST API integrations, and SQLite storage with a reduced memory footprint.',
      problemScope:
          'Healthcare providers and patients needed a dependable, responsive Android application for scheduling appointments and managing patient records across a wide range of Android devices with constrained memory.',
      technicalArchitecture:
          'Built natively with Java and the Android SDK, integrating REST APIs for healthcare service workflows and SQLite for local patient and appointment data storage, with responsive XML layouts tuned for low memory usage.',
      hardChallenges:
          'Translating complex healthcare product requirements into intuitive navigation and reliable UI components while keeping the application memory footprint lean across diverse Android hardware tiers.',
      quantifiableImpact:
          'Delivered streamlined appointment booking and patient record management with improved navigation responsiveness and reduced memory footprint across diverse Android devices.',
      platforms: ['Android'],
      screenshotUrl: null,
      links: [
        ProjectLink(
          label: 'GitHub',
          url: 'https://github.com/JayDutta7',
          type: ProjectLinkType.github,
        ),
      ],
    ),

    // 7. Matrix Media Solution - Staffer
    Project(
      title: 'Staffer',
      period: 'Nov 2018 – Dec 2019',
      company: 'Matrix Media Solution Pvt. Ltd.',
      category: ProjectCategory.clientSolutions,
      stackSummary: 'Native Android · Android SDK · Retrofit · REST APIs · GPS Location Services',
      techStack: [
        'Android SDK',
        'Retrofit',
        'REST APIs',
        'GPS Location Services',
      ],
      overview:
          'Workforce and attendance management Android application supporting employee scheduling, real-time shift tracking, and field workforce operations with third-party REST API integrations.',
      myRole:
          'Android Developer building employee scheduling, live shift tracking, GPS-backed field attendance workflows, third-party REST API integrations, and performance/memory optimizations.',
      problemScope:
          'Organizations managing distributed shift workers needed reliable employee scheduling, real-time shift tracking, and location-aware field attendance across fragmented Android OS versions and low-to-mid range hardware.',
      technicalArchitecture:
          'Native Android application utilizing Retrofit for third-party REST API integrations and GPS Location Services for real-time shift and attendance tracking across diverse Android OS versions.',
      hardChallenges:
          'Optimizing execution speed and eliminating memory leaks on low-to-mid range Android devices while keeping third-party REST API integrations stable across multiple Android OS versions.',
      quantifiableImpact:
          'Improved application runtime speed and reduced memory leaks across budget hardware models while enabling reliable field workforce scheduling and attendance tracking.',
      platforms: ['Android'],
      screenshotUrl: null,
      links: [
        ProjectLink(
          label: 'GitHub',
          url: 'https://github.com/JayDutta7',
          type: ProjectLinkType.github,
        ),
      ],
    ),

    // 8. Natit Solved - Captain Logistics
    Project(
      title: 'Captain Logistics',
      period: 'Apr 2017 – Nov 2018',
      company: 'Natit Solved Pvt. Ltd.',
      category: ProjectCategory.clientSolutions,
      stackSummary: 'Native Android · Android SDK · Google Maps API · Background Location Services',
      techStack: [
        'Android SDK',
        'Google Maps API',
        'Background Location Services',
        'REST APIs',
      ],
      overview:
          'Real-time fleet logistics and consignment tracking Android application for drivers and dispatchers with live route updates and status synchronization.',
      myRole:
          'Junior Android Developer building driver and dispatcher tracking workflows, Google Maps API route views, background location services, and consignment status synchronization.',
      problemScope:
          'Logistics drivers and dispatchers needed live visibility into active consignments, delivery routes, and status transitions without manually relaying location updates.',
      technicalArchitecture:
          'Native Android application combining Google Maps API for live route rendering, Background Location Services for continuous driver tracking, and RESTful status synchronization.',
      hardChallenges:
          'Keeping driver route updates and consignment statuses reliably synchronized in the background while maintaining smooth map rendering and stable production performance.',
      quantifiableImpact:
          'Enabled real-time fleet and consignment visibility for both drivers and dispatchers, improving delivery coordination and live status tracking accuracy.',
      platforms: ['Android'],
      screenshotUrl: null,
      links: [
        ProjectLink(
          label: 'GitHub',
          url: 'https://github.com/JayDutta7',
          type: ProjectLinkType.github,
        ),
      ],
    ),

    // 9. Natit Solved - Massage Club
    Project(
      title: 'Massage Club',
      period: 'Apr 2017 – Nov 2018',
      company: 'Natit Solved Pvt. Ltd.',
      category: ProjectCategory.clientSolutions,
      stackSummary: 'Native Android · Java · Android SDK · REST APIs · JSON · Material UI',
      techStack: [
        'Android SDK',
        'Java',
        'REST APIs',
        'JSON',
        'Material UI',
        'GPS Location Services',
      ],
      overview:
          'On-demand in-home massage and wellness Android application (massageclub.ca) powering client and therapist workflows with appointment scheduling, geolocation-based therapist matching, treatment customization, and secure booking management.',
      myRole:
          'Junior Android Developer implementing client and therapist booking workflows, geolocation-based therapist matching, treatment customization, REST/JSON integrations, Material UI refinements, and bug fixing.',
      problemScope:
          'Clients booking in-home wellness sessions and mobile therapists needed coordinated Android workflows for discovering nearby therapists, customizing treatments, scheduling appointments, and managing bookings securely.',
      technicalArchitecture:
          'Native Android application built with Java, Android SDK, Material UI, REST APIs, and JSON payload parsing, integrated with geolocation services to match clients with nearby therapists.',
      hardChallenges:
          'Coordinating dual client and therapist scheduling flows, resolving critical production bugs, refining UI layout performance, and supporting continuous build verification testing.',
      quantifiableImpact:
          'Delivered a production on-demand wellness booking experience for massageclub.ca across client and therapist apps with improved UI responsiveness and build stability.',
      platforms: ['Android'],
      screenshotUrl: 'assets/images/massageclub.jpg',
      links: [
        ProjectLink(
          label: 'Play Store',
          url: 'https://play.google.com/store/apps/details?id=com.massageclub&hl=en',
          type: ProjectLinkType.playStore,
        ),
        ProjectLink(
          label: 'massageclub.ca',
          url: 'https://massageclub.ca',
          type: ProjectLinkType.web,
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // Personal R&D Projects (from Jayajit_Dutta_CV.pdf — Page 3)
    // -------------------------------------------------------------------------

    // 10. Personal R&D - SiInterview
    Project(
      title: 'SiInterview',
      period: 'Personal R&D',
      company: 'AI-Powered Interview Prep',
      category: ProjectCategory.personal,
      stackSummary: 'Flutter · Dart · Riverpod · Clean Architecture · Isar · Gemini API · LiteRT · MediaPipe',
      techStack: [
        'Flutter',
        'Dart',
        'Riverpod',
        'MVVM',
        'Clean Architecture',
        'Isar',
        'Gemini API',
        'Speech-to-Text',
        'Text-to-Speech',
        'LiteRT (TFLite)',
        'MediaPipe Vision',
        'Google Face Detector',
      ],
      overview:
          'AI-powered technical interview preparation app combining Gemini API structured JSON quizzes with deduplication, reactive Isar local streams, score history analytics, and a live 1:1 camera and voice mock interview module with real-time conversational AI evaluation.',
      myRole:
          'Creator & Solo Architect — designed the Flutter MVVM + Clean Architecture codebase, Riverpod state management, reactive Isar storage layer, Gemini API quiz pipeline, and real-time voice/vision mock interview module.',
      problemScope:
          'Static interview question banks repeat prompts quickly and cannot simulate live spoken technical interviews. SiInterview explores an offline-capable Flutter experience with non-repeating AI-generated quizzes, score tracking, and interactive camera-and-voice mock interviews.',
      technicalArchitecture:
          'Architected in Flutter with MVVM + Clean Architecture, Riverpod state management, and reactive Isar local streams. Pairs Gemini API structured JSON quizzes with local deduplication and an analytics dashboard tracking score history. Live 1:1 mock interviews combine Speech-to-Text, Text-to-Speech (with barge-in interruption), Google Face Detector powered by LiteRT and the MediaPipe Vision library, and real-time conversational AI evaluation.',
      hardChallenges:
          'Coordinating low-latency bidirectional voice interaction with barge-in interruption between Speech-to-Text and Text-to-Speech, running on-device face detection smoothly via LiteRT and MediaPipe Vision, and preventing repeat AI-generated quiz questions with local deduplication.',
      quantifiableImpact:
          'Demonstrates end-to-end integration of Flutter Clean Architecture, reactive Isar streams, structured Gemini API JSON generation, real-time conversational AI evaluation, and on-device vision/voice pipelines.',
      keyFeatures: [
        'Gemini API structured JSON quizzes with deduplication to prevent repeat questions',
        'Reactive Isar local streams powering an analytics dashboard for score history',
        'Live 1:1 camera & voice mock interview with Speech-to-Text and barge-in-interruptible Text-to-Speech',
        'On-device Google Face Detector powered by LiteRT and the MediaPipe Vision library',
        'Real-time conversational AI answer evaluation',
      ],
      platforms: ['Android', 'iOS'],
      screenshotUrl: null,
      links: [
        ProjectLink(
          label: 'GitHub',
          url: 'https://github.com/JayDutta7',
          type: ProjectLinkType.github,
        ),
      ],
    ),

    // 11. Personal R&D - Smart Doc Scanner
    Project(
      title: 'Smart Doc Scanner',
      period: 'Active R&D',
      company: 'Multi-Tier AI OCR & Vision',
      category: ProjectCategory.personal,
      stackSummary: 'Native Android · CameraX · ML Kit · Cloud Vision API · Gemini API · LiteRT · ZXing',
      techStack: [
        'Android SDK',
        'CameraX',
        'Google ML Kit',
        'Google Cloud Vision API',
        'Gemini API',
        'LiteRT (TFLite)',
        'ZXing Core',
      ],
      overview:
          'Multi-tier AI OCR and computer vision Android tool engineered with Google ML Kit, Cloud Vision API, and Gemini verification, featuring CameraX image segmentation, object detection, LiteRT (TFLite) recognition, and ZXing QR generation & sharing.',
      myRole:
          'Creator & Solo Engineer — built the multi-tier OCR pipeline, CameraX capture/segmentation and object detection workflows, LiteRT (TFLite) recognition integration, ZXing QR generation/sharing, and ongoing Bengali OCR / searchable PDF R&D.',
      problemScope:
          'Single-tier mobile OCR often struggles with complex document layouts, low-contrast photos, and regional scripts such as Bengali. This tool explores combining fast on-device recognition with cloud OCR and LLM verification.',
      technicalArchitecture:
          'Native Android computer vision pipeline integrating CameraX image segmentation and object detection, Google ML Kit OCR, LiteRT (TFLite) recognition, Google Cloud Vision API, Gemini API verification, and ZXing Core for QR code generation and sharing.',
      hardChallenges:
          'Orchestrating fast on-device inference alongside Cloud Vision API and Gemini verification, while actively developing accurate Bengali text recognition from images and searchable PDF generation.',
      quantifiableImpact:
          'Ongoing personal R&D tool actively expanding toward Bengali text recognition from images and searchable PDF export.',
      keyFeatures: [
        'Multi-tier OCR pipeline: Google ML Kit, Cloud Vision API & Gemini verification',
        'CameraX image segmentation and object detection',
        'On-device LiteRT (TFLite) recognition',
        'ZXing Core QR code generation and sharing',
        'Active R&D: Bengali text recognition from images & searchable PDF generation',
      ],
      platforms: ['Android'],
      screenshotUrl: null,
      links: [
        ProjectLink(
          label: 'GitHub',
          url: 'https://github.com/JayDutta7',
          type: ProjectLinkType.github,
        ),
      ],
    ),

    // 12. Personal R&D - Odometer Scanner
    Project(
      title: 'Odometer Scanner',
      period: 'Training · 90%+',
      company: 'On-Device ML & Computer Vision',
      category: ProjectCategory.personal,
      stackSummary: 'Native Android · LiteRT (TFLite) · Roboflow · TRODO · X-AnyLabeling · Kaggle',
      techStack: [
        'Android SDK',
        'LiteRT (TFLite)',
        'TRODO',
        'Roboflow',
        'X-AnyLabeling',
        'Kaggle Notebook',
      ],
      overview:
          'On-device bike and car odometer scanner using a custom LiteRT model stored in Android assets and invoked locally. Currently training toward 90%+ accuracy.',
      myRole:
          'Creator & ML/Android Engineer — curating real-world bike and car odometer images from TRODO and Roboflow, performing dataset annotation and detailing with X-AnyLabeling, training and exporting the LiteRT model via Kaggle Notebooks, and integrating asset-bundled on-device inference in Android.',
      problemScope:
          'Reading real-world bike and car odometers on mobile devices involves glare, motion blur, angled dashboards, analog/digital fonts, and low lighting. Off-the-shelf generic OCR struggles on odometer clusters, motivating a custom lightweight on-device model.',
      technicalArchitecture:
          'End-to-end custom ML pipeline combining real-world bike and car odometer images from the TRODO dataset and Roboflow, detailed labeling/annotation with X-AnyLabeling, iterative model training and evaluation inside Kaggle Notebooks, conversion to a LiteRT (.tflite) model stored in Android assets, and local on-device invocation directly from Android.',
      hardChallenges:
          'Curating clean, balanced real-world bike and car odometer imagery across lighting and angle variations, producing precise bounding/digit annotations with X-AnyLabeling, and tuning model accuracy toward the 90%+ target while keeping the LiteRT asset compact for mobile inference.',
      quantifiableImpact:
          'Active training phase — iterating on dataset detailing, labeling quality, and Kaggle training runs to push real-world odometer recognition accuracy past 90%+.',
      keyFeatures: [
        'TRODO & Roboflow real-world bike and car odometer datasets',
        'Annotation & detailing with X-AnyLabeling',
        'Trained in Kaggle Notebooks; exported as LiteRT (.tflite)',
        'Stored in Android assets & invoked locally on-device (90%+ target)',
      ],
      platforms: ['Android'],
      screenshotUrl: null,
      links: [
        ProjectLink(
          label: 'GitHub',
          url: 'https://github.com/JayDutta7',
          type: ProjectLinkType.github,
        ),
      ],
    ),

    // 13. Personal R&D - Personal Portfolio
    Project(
      title: 'Personal Portfolio',
      period: 'Live · Ongoing',
      company: 'Developer Portfolio Web App',
      category: ProjectCategory.personal,
      stackSummary: 'Flutter · Dart · Riverpod · GitHub Pages',
      techStack: [
        'Flutter',
        'Dart',
        'Riverpod',
        'GitHub Pages',
        'GitHub Actions',
      ],
      overview:
          'Responsive developer portfolio web application built with Flutter, Dart, and Riverpod showcasing mobile applications, technical expertise, and career highlights — hosted on GitHub Pages (jaydutta7.github.io/Portfolio).',
      myRole:
          'Creator & Engineer — designed, implemented, tested, and deployed the responsive Flutter Web application with Riverpod state management and automated GitHub Pages deployment.',
      problemScope:
          'Needed a responsive, self-engineered portfolio website presenting commercial case studies, personal R&D work, technical capabilities, career progression, and downloadable resume across mobile, tablet, and desktop devices.',
      technicalArchitecture:
          'Flutter Web application powered by Dart and Riverpod with multi-language support (English, Bengali, Hindi), adaptive responsive layouts, and automated GitHub Actions deployment to GitHub Pages.',
      hardChallenges:
          'Maintaining smooth animations, accessible contrast, and zero layout overflow from compact 320px phones up to 2560px ultrawide displays.',
      quantifiableImpact:
          'Live developer portfolio deployed at jaydutta7.github.io/Portfolio with automated CI/CD builds and verified widget/responsive test coverage.',
      keyFeatures: [
        'Responsive layouts verified across 12 screen sizes (320px to 2560px)',
        'Riverpod state management with multi-language support (EN / BN / HI)',
        'Dedicated Enterprise Case Studies and Personal R&D Projects sections',
        'Deployed via GitHub Actions to GitHub Pages',
      ],
      platforms: ['Web'],
      screenshotUrl: null,
      links: [
        ProjectLink(
          label: 'Live Site',
          url: 'https://jaydutta7.github.io/Portfolio/',
          type: ProjectLinkType.web,
        ),
        ProjectLink(
          label: 'GitHub',
          url: 'https://github.com/JayDutta7',
          type: ProjectLinkType.github,
        ),
      ],
    ),
  ];

  static const Profile _englishProfile = Profile(
    name: name,
    title: 'Senior Android & Flutter Engineer',
    subtitle: 'Senior Android & Flutter Engineer | Mobile Tech Lead | GenAI & On-Device ML',
    experienceBadge: '9+ Years Experience',
    location: 'Serampore, West Bengal, India',
    phone: phone,
    email: email,
    linkedInUrl: linkedInUrl,
    githubUrl: githubUrl,
    heroIntro:
        'Senior Android & Flutter Engineer — 9+ years building, deploying, and scaling mission-critical mobile systems, now bridging Native Android and Flutter with Generative AI and on-device ML.',
    aboutMe:
        'I am a Senior Android & Flutter Engineer with over 9 years of production experience building native Android and cross-platform Flutter applications end-to-end — from system architecture to store releases — now bridging traditional mobile engineering with Generative AI and on-device ML.\n\nMy core technical stack includes Native Android (Kotlin, Java), Jetpack Compose, Android SDK, CameraX, MVVM, Clean Architecture, Coroutines, Flow, Koin, Hilt, RxJava2, LiveData, Flutter (Dart), Riverpod, BLoC, Provider, Room DB, SQLite, Isar, sqflite, Retrofit, and RESTful APIs.\n\nI also build LLM-powered and on-device vision workflows using Gemini API, OpenAI API, Google ML Kit (OCR, Face Detection, Image Segmentation, Object Detection), Google Cloud Vision API, LiteRT (TFLite), MediaPipe Vision, and ZXing Core — alongside Platform/Method Channels, NDK/JNI, Bluetooth/BLE, Foreground Services, Real-Time GPS & Location Services, Encrypted SharedPreferences, and offline-first sync.\n\nOver the course of my career across Shyam Steel Industries, DCC Services, Matrix Media Solution, and Natit Solved, I have modernized legacy Java codebases to Kotlin & Jetpack Compose, led a 3-developer Agile/Scrum squad, reduced crash rates by 20%, and improved app runtime performance by 20%. Available to join immediately.',
    profilePicture: profilePicture,
    resumeAssetPath: resumeAssetPath,
    resumeDownloadFileName: resumeDownloadFileName,
    seoTitle: 'Jayajit Dutta | Senior Android & Flutter Engineer (9+ Years)',
    seoDescription:
        'Senior Android & Flutter Engineer with 9+ years of production experience across Native Android, Flutter, Generative AI, and on-device ML.',
    skillCategories: [
      SkillCategory(
        title: 'Generative AI & On-Device ML',
        iconAsset: 'ai',
        skills: [
          'Gemini API',
          'OpenAI API',
          'ML Kit OCR',
          'ML Kit Face Detection',
          'Image Segmentation',
          'Object Detection',
          'Google Cloud Vision API',
          'LiteRT (TFLite)',
          'MediaPipe Vision',
          'Speech-to-Text',
          'Text-to-Speech',
        ],
      ),
      SkillCategory(
        title: 'Languages & Native Android',
        iconAsset: 'mobile',
        skills: [
          'Kotlin',
          'Dart',
          'Java',
          'Android SDK',
          'Jetpack Compose',
          'CameraX',
          'Coroutines',
          'Flow',
        ],
      ),
      SkillCategory(
        title: 'Architecture & DI',
        iconAsset: 'architecture',
        skills: [
          'Clean Architecture',
          'Multi-Module',
          'MVVM',
          'UDF',
          'Koin',
          'Hilt',
          'RxJava2',
          'LiveData',
        ],
      ),
      SkillCategory(
        title: 'Cross-Platform (Flutter)',
        iconAsset: 'state',
        skills: [
          'Flutter',
          'Riverpod',
          'BLoC',
          'Provider',
          'Method Channels',
          'Platform Channels',
        ],
      ),
      SkillCategory(
        title: 'Data & Storage',
        iconAsset: 'storage',
        skills: [
          'Room DB',
          'SQLite',
          'Isar',
          'sqflite',
          'Firebase RTDB',
          'Encrypted SharedPrefs',
          'Offline-First Sync',
        ],
      ),
      SkillCategory(
        title: 'Networking & Hardware',
        iconAsset: 'networking',
        skills: [
          'Retrofit',
          'RESTful APIs',
          'Firebase FCM',
          'Payment Gateways',
          'ZXing Core (QR)',
          'Bluetooth / BLE',
          'GPS & Location',
          'Foreground Services',
          'NDK / JNI',
        ],
      ),
      SkillCategory(
        title: 'Tools & Methodologies',
        iconAsset: 'tools',
        skills: [
          'Git',
          'GitHub',
          'GitHub Actions',
          'Bitbucket',
          'CI/CD Pipelines',
          'Postman',
          'Android Studio',
          'Agile / Scrum',
          'Material Design 3',
        ],
      ),
    ],
    experience: [
      ExperienceItem(
        company: 'Shyam Steel Industries Ltd.',
        role: 'Senior Android Developer & Flutter Developer',
        period: 'Sep 2020 – Present',
        isCurrent: true,
        highlights: [
          'Architected and delivered 5+ flagship enterprise mobile apps: Ghareka PMT, Ghareka Consumer App, Pariwar App, Buildistan, and Retail CRM — improving runtime performance by 20%.',
          'Spearheaded migration from legacy Java to Kotlin and Jetpack Compose, reducing application crash rates by 20% and improving maintainability.',
          'Led and mentored a 3-developer Agile/Scrum squad, driving sprint planning, architectural code reviews, and on-time feature delivery.',
          'Integrated RESTful APIs, background push notifications, and real-time GPS location tracking for field workforce operations, driving a 15% increase in user engagement.',
        ],
      ),
      ExperienceItem(
        company: 'DCC Services Pvt. Ltd.',
        role: 'Android Developer (Associate Consultant)',
        period: 'Jan 2020 – Sep 2020',
        highlights: [
          'Engineered "DrLife" healthcare & medical services Android app (Java, Android SDK, REST APIs, SQLite) with appointment booking, patient record management, intuitive navigation, and responsive layouts.',
          'Collaborated with product managers to build reliable UI components with a reduced memory footprint across diverse Android devices.',
        ],
      ),
      ExperienceItem(
        company: 'Matrix Media Solution Pvt. Ltd.',
        role: 'Android Developer',
        period: 'Nov 2018 – Dec 2019',
        highlights: [
          'Built "Staffer" workforce & attendance management app (Android SDK, Retrofit, GPS Location Services) with employee scheduling, real-time shift tracking, and third-party REST API integrations.',
          'Optimized application execution speed and minimized memory leaks across low-to-mid range mobile hardware models.',
        ],
      ),
      ExperienceItem(
        company: 'Natit Solved Pvt. Ltd.',
        role: 'Android Developer (Junior Android Developer)',
        period: 'Apr 2017 – Nov 2018',
        highlights: [
          'Developed "Captain Logistics" fleet & delivery tracking app (Android SDK, Google Maps API, Background Location Services) with live route updates and status synchronization.',
          'Built "Massage Club" (massageclub.ca) on-demand in-home massage & wellness app (Java, Android SDK, REST APIs, JSON, Material UI) with client/therapist scheduling and geolocation matching.',
        ],
      ),
    ],
    projects: _verifiedProjects,
    stats: [
      StatItem(value: '9+', label: 'Years Experience'),
      StatItem(value: '13+', label: 'Production Apps'),
      StatItem(value: '4', label: 'Companies'),
      StatItem(value: '2', label: 'Platforms (Android + Flutter)'),
      StatItem(value: '50K+', label: 'Downloads'),
      StatItem(value: '99.8%+', label: 'Crash-Free Rates'),
    ],
    education: [
      EducationItem(
        title: 'Master of Computer Applications (MCA)',
        institution: 'Brainware Group of Institutions',
        period: '2012 – 2015',
        detail: 'CGPA: 7.23 · First Class',
        degreeType: 'Post-Graduation Degree',
        location: 'Kolkata, West Bengal',
        coursework: [
          'Advanced Data Structures',
          'Software Architecture',
          'Distributed Systems',
          'Object-Oriented Design',
          'RDBMS & SQL',
        ],
      ),
      EducationItem(
        title: 'Bachelor of Computer Applications (BCA)',
        institution: 'Meghnad Saha Institute of Technology',
        period: '2008 – 2011',
        detail: 'CGPA: 7.21 · First Class',
        degreeType: 'Undergraduate Degree',
        location: 'Kolkata, West Bengal',
        coursework: [
          'C / C++ & Core Java',
          'Algorithms & Data Structures',
          'Database Management Systems',
          'Computer Networks',
          'Operating Systems',
        ],
      ),
      EducationItem(
        title: 'Professional Android Developer',
        institution: 'Ejob India',
        period: '2016 – 2017',
        isCertification: true,
        degreeType: 'Professional Certification',
        location: 'Kolkata, West Bengal',
        coursework: [
          'Native Android SDK',
          'Java & Kotlin',
          'SQLite',
          'REST APIs & Networking',
        ],
      ),
      EducationItem(
        title: 'Higher Secondary (12th)',
        institution: 'Serampore High School',
        period: '2006 – 2008',
        detail: 'Pure Science & Mathematics Stream',
        degreeType: 'Higher Secondary (12th)',
        location: 'Serampore, Hooghly, West Bengal',
        coursework: [
          'Pure Science & Math',
          'Physics',
          'Chemistry',
          'Computer Fundamentals',
          'English',
        ],
      ),
      EducationItem(
        title: 'Madhyamik (10th)',
        institution: 'Serampore Union Institution',
        period: '2006',
        detail: 'WBBSE Board · General Secondary',
        degreeType: 'Secondary Schooling (10th)',
        location: 'Serampore, Hooghly, West Bengal',
        coursework: [
          'Mathematics & Sciences',
          'Physical Science',
          'Life Science',
          'Language & Literature',
          'History & Civics',
        ],
      ),
    ],
    flutterArchitecturePipeline: [
      'Flutter UI (Material Design 3)',
      'Riverpod / BLoC / Provider State',
      'Clean Architecture & UDF',
      'Platform / Method Channels',
      'RESTful APIs & Retrofit',
      'Offline Database (SQLite / sqflite)',
      'Firebase RTDB & FCM',
      'CI/CD & Production Release',
    ],
    androidArchitecturePipeline: [
      'Jetpack Compose / Material Design 3',
      'MVVM & Unidirectional Data Flow',
      'Multi-Module Clean Architecture',
      'ViewModel & LiveData / Flow',
      'Dependency Injection (Hilt / Koin)',
      'Coroutines, Flow & RxJava2',
      'Retrofit & RESTful APIs',
      'Room DB & Encrypted SharedPreferences',
      'Foreground Services / NDK / BLE',
      'CI/CD & Production Release',
    ],
  );

  static const Profile _bengaliProfile = Profile(
    name: name,
    title: 'সিনিয়র অ্যান্ড্রয়েড ও ফ্ল্যাটার ইঞ্জিনিয়ার',
    subtitle: 'মোবাইল টেক লিড · জেন-এআই ও অন-ডিভাইস এমএল · ৯+ বছরের অভিজ্ঞতা',
    experienceBadge: '৯+ বছরের অভিজ্ঞতা',
    location: 'শ্রীরামপুর, পশ্চিমবঙ্গ, ভারত',
    phone: phone,
    email: email,
    linkedInUrl: linkedInUrl,
    githubUrl: githubUrl,
    heroIntro:
        '৯+ বছরের উৎপাদন অভিজ্ঞতা সম্পন্ন সিনিয়র অ্যান্ড্রয়েড ও ফ্ল্যাটার ইঞ্জিনিয়ার। নেটিভ অ্যান্ড্রয়েড (Kotlin, Jetpack Compose), ফ্ল্যাটার (Dart, BLoC, Riverpod), এবং ক্লিন আর্কিটেকচার সিস্টেমে পারদর্শী।',
    aboutMe:
        'আমি ৯ বছরেরও বেশি অভিজ্ঞতাসম্পন্ন সিনিয়র অ্যান্ড্রয়েড ও ফ্ল্যাটার ইঞ্জিনিয়ার। আর্কিটেকচার থেকে প্রোডাকশন রিলিজ পর্যন্ত ১৩টি যাচাইকৃত প্রোডাকশন অ্যাপ তৈরি করেছি। আমার কাজের মূল শক্তি হল ক্লিন আর্কিটেকচার, অফলাইন-ফার্স্ট সিঙ্ক, এবং উচ্চ পারফরম্যান্স নিশ্চিত করা।',
    profilePicture: profilePicture,
    resumeAssetPath: resumeAssetPath,
    resumeDownloadFileName: resumeDownloadFileName,
    seoTitle: 'জয়জিৎ দত্ত | সিনিয়র অ্যান্ড্রয়েড ও ফ্ল্যাটার ইঞ্জিনিয়ার',
    seoDescription: '৯+ বছরের অভিজ্ঞতাসম্পন্ন সিনিয়র অ্যান্ড্রয়েড ও ফ্ল্যাটার ইঞ্জিনিয়ার।',
    skillCategories: [
      SkillCategory(
        title: 'জেনারেটিভ এআই ও অন-ডিভাইস এমএল',
        iconAsset: 'ai',
        skills: [
          'Gemini API',
          'OpenAI API',
          'ML Kit OCR',
          'ML Kit Face Detection',
          'Image Segmentation',
          'Object Detection',
          'Google Cloud Vision API',
          'LiteRT (TFLite)',
          'MediaPipe Vision',
          'Speech-to-Text',
          'Text-to-Speech',
        ],
      ),
      SkillCategory(
        title: 'ভাষা ও নেটিভ অ্যান্ড্রয়েড',
        iconAsset: 'mobile',
        skills: [
          'Kotlin',
          'Dart',
          'Java',
          'Android SDK',
          'Jetpack Compose',
          'CameraX',
          'Coroutines',
          'Flow',
        ],
      ),
      SkillCategory(
        title: 'আর্কিটেকচার ও ডিআই',
        iconAsset: 'architecture',
        skills: [
          'Clean Architecture',
          'Multi-Module',
          'MVVM',
          'UDF',
          'Koin',
          'Hilt',
          'RxJava2',
          'LiveData',
        ],
      ),
      SkillCategory(
        title: 'ক্রস-প্ল্যাটফর্ম (ফ্ল্যাটার)',
        iconAsset: 'state',
        skills: [
          'Flutter',
          'Riverpod',
          'BLoC',
          'Provider',
          'Method Channels',
          'Platform Channels',
        ],
      ),
      SkillCategory(
        title: 'ডাটা ও স্টোরেজ',
        iconAsset: 'storage',
        skills: [
          'Room DB',
          'SQLite',
          'Isar',
          'sqflite',
          'Firebase RTDB',
          'Encrypted SharedPrefs',
          'Offline-First Sync',
        ],
      ),
      SkillCategory(
        title: 'নেটওয়ার্কিং ও হার্ডওয়্যার',
        iconAsset: 'networking',
        skills: [
          'Retrofit',
          'RESTful APIs',
          'Firebase FCM',
          'Payment Gateways',
          'ZXing Core (QR)',
          'Bluetooth / BLE',
          'GPS & Location',
          'Foreground Services',
          'NDK / JNI',
        ],
      ),
      SkillCategory(
        title: 'টুলস ও মেথডোলজি',
        iconAsset: 'tools',
        skills: [
          'Git',
          'GitHub',
          'GitHub Actions',
          'Bitbucket',
          'CI/CD Pipelines',
          'Postman',
          'Android Studio',
          'Agile / Scrum',
          'Material Design 3',
        ],
      ),
    ],
    experience: [
      ExperienceItem(
        company: 'শ্যাম স্টিল ইন্ডাস্ট্রিজ লিমিটেড',
        role: 'সিনিয়র অ্যান্ড্রয়েড ও ফ্ল্যাটার ডেভেলপার',
        period: 'সেপ্টেম্বর ২০২০ – বর্তমান',
        isCurrent: true,
        highlights: [
          'ঘরেকা পিএমটি, ঘরেকা কনজিউমার অ্যাপ, পরিবার অ্যাপ, বিল্ডিস্টান এবং রিটেল সিআরএম আর্কিটেক্ট ও তৈরি করেছেন।',
          'লেগ্যাসি জাভা থেকে কোটলিন ও জেটপ্যাক কম্পোজে মাইগ্রেশনের মাধ্যমে ক্র্যাশ রেট ২০% কমিয়েছেন এবং পারফরম্যান্স ২০% বাড়িয়েছেন।',
        ],
      ),
      ExperienceItem(
        company: 'ডিসিসি সার্ভিসেস প্রাইভেট লিমিটেড',
        role: 'অ্যান্ড্রয়েড ডেভেলপার (অ্যাসোসিয়েট কনসালটেন্ট)',
        period: 'জানুয়ারি ২০২০ – সেপ্টেম্বর ২০২০',
        highlights: ['ডক্টরলাইফ হেলথকেয়ার অ্যাপ্লিকেশনে অ্যাপয়েন্টমেন্ট বুকিং, পেশেন্ট রেকর্ড ও SQLite স্টোরেজ তৈরি করেছেন (Java, Android SDK, REST APIs)।'],
      ),
      ExperienceItem(
        company: 'ম্যাট্রিক্স মিডিয়া সলিউশন প্রাইভেট লিমিটেড',
        role: 'অ্যান্ড্রয়েড ডেভেলপার',
        period: 'নভেম্বর ২০১৮ – ডিসেম্বর ২০১৯',
        highlights: ['স্টাফার ওয়ার্কফোর্স অ্যাপে এমপ্লয়ি শিডিউলিং, রিয়েল-টাইম শিফট ট্র্যাকিং ও GPS লোকেশন সার্ভিস তৈরি করেছেন (Retrofit, REST APIs)।'],
      ),
      ExperienceItem(
        company: 'ন্যাট ইট সলভড প্রাইভেট লিমিটেড',
        role: 'অ্যান্ড্রয়েড ডেভেলপার (জুনিয়র)',
        period: 'এপ্রিল ২০১৭ – নভেম্বর ২০১৮',
        highlights: ['ক্যাপ্টেন লজিস্টিক্সে Google Maps ও ব্যাকগ্রাউন্ড লোকেশন ট্র্যাকিং এবং মাসাজ ক্লাব (massageclub.ca) বুকিং অ্যাপ তৈরি করেছেন।'],
      ),
    ],
    projects: _verifiedProjects,
    stats: [
      StatItem(value: '৯+', label: 'বছরের অভিজ্ঞতা'),
      StatItem(value: '১৩+', label: 'প্রোডাকশন অ্যাপ'),
      StatItem(value: '৪', label: 'কোম্পানি'),
      StatItem(value: '২', label: 'প্ল্যাটফর্ম (Android + Flutter)'),
      StatItem(value: '৫০K+', label: 'ডাউনলোড'),
      StatItem(value: '৯৯.৮%+', label: 'ক্র্যাশ-মুক্ত হার'),
    ],
    education: [
      EducationItem(
        title: 'মাস্টার অফ কম্পিউটার অ্যাপ্লিকেশন (MCA)',
        institution: 'ব্রেনওয়্যার গ্রুপ অফ ইনস্টিটিউশন',
        period: '২০১২ – ২০১৫',
        detail: 'CGPA: 7.23 · প্রথম শ্রেণি',
        degreeType: 'স্নাতকোত্তর ডিগ্রি',
        location: 'কলকাতা, পশ্চিমবঙ্গ',
        coursework: [
          'উন্নত ডেটা স্ট্রাকচার',
          'সফ্টওয়্যার আর্কিটেকচার',
          'ডিস্ট্রিবিউটেড সিস্টেম',
          'অবজেক্ট ওরিয়েন্টেড ডিজাইন',
          'আরডিবিএমএস ও এসকিউএল',
        ],
      ),
      EducationItem(
        title: 'ব্যাচেলর অফ কম্পিউটার অ্যাপ্লিকেশন (BCA)',
        institution: 'মেঘনাদ সাহা ইনস্টিটিউট অফ টেকনোলজি',
        period: '২০০৮ – ২০১১',
        detail: 'CGPA: 7.21 · প্রথম শ্রেণি',
        degreeType: 'স্নাতক ডিগ্রি',
        location: 'কলকাতা, পশ্চিমবঙ্গ',
        coursework: [
          'সি / সি++ ও জাভা',
          'অ্যালগরিদম ও ডেটা স্ট্রাকচার',
          'ডাটাবেস ম্যানেজমেন্ট সিস্টেম',
          'কম্পিউটার নেটওয়ার্কিং',
          'অপারেটিং সিস্টেম',
        ],
      ),
      EducationItem(
        title: 'প্রফেশনাল অ্যান্ড্রয়েড ডেভেলপার',
        institution: 'ইজব ইন্ডিয়া',
        period: '২০১৬ – ২০১৭',
        isCertification: true,
        degreeType: 'প্রফেশনাল সার্টিফিকেশন',
        location: 'কলকাতা, পশ্চিমবঙ্গ',
        coursework: [
          'নেটিভ অ্যান্ড্রয়েড এসডিকে',
          'জাভা ও কোটলিন',
          'এসকিউএললাইট',
          'রেস্ট এপিআই ও নেটওয়ার্কিং',
        ],
      ),
      EducationItem(
        title: 'উচ্চ মাধ্যমিক (দ্বাদশ শ্রেণি)',
        institution: 'শ্রীরামপুর হাই স্কুল',
        period: '২০০৬ – ২০০৮',
        detail: 'বিশুদ্ধ বিজ্ঞান ও গণিত শাখা',
        degreeType: 'উচ্চ মাধ্যমিক (১২তম)',
        location: 'শ্রীরামপুর, হুগলি, পশ্চিমবঙ্গ',
        coursework: [
          'বিশুদ্ধ বিজ্ঞান ও গণিত',
          'পদার্থবিজ্ঞান',
          'রসায়ন',
          'কম্পিউটার বিজ্ঞান',
          'ইংরেজি সাহিত্য',
        ],
      ),
      EducationItem(
        title: 'মাধ্যমিক (দশম শ্রেণি)',
        institution: 'শ্রীরামপুর ইউনিয়ন ইনস্টিটিউশন',
        period: '২০০৬',
        detail: 'WBBSE বোর্ড · মাধ্যমিক পাঠ্যক্রম',
        degreeType: 'মাধ্যমিক স্কুলিং (১০তম)',
        location: 'শ্রীরামপুর, হুগলি, পশ্চিমবঙ্গ',
        coursework: [
          'গণিত ও বিজ্ঞান',
          'ভৌত বিজ্ঞান',
          'জীবন বিজ্ঞান',
          'ভাষা ও সাহিত্য',
          'ইতিহাস ও ভূগোল',
        ],
      ),
    ],
    flutterArchitecturePipeline: [
      'ফ্ল্যাটার ইউআই',
      'বিএলওসি / রিভারপোড',
      'ক্লিন আর্কিটেকচার',
      'রেস্ট এপিআই ও ওয়েবসকেট',
      'অফলাইন ডাটাবেস',
      'প্রোডাকশন রিলিজ',
    ],
    androidArchitecturePipeline: [
      'জেটপ্যাক কম্পোজ ইউআই',
      'এমভিভিএম আর্কিটেকচার',
      'ক্লিন আর্কিটেকচার',
      'কোরুটিন্স ও ফ্লো',
      'রুম ডিবি ও এনক্রিপ্টেড প্রেফারেন্স',
      'প্রোডাকশন রিলিজ',
    ],
  );

  static const Profile _hindiProfile = Profile(
    name: name,
    title: 'सीनियर एंड्रॉइड और फ़्लटर इंजीनियर',
    subtitle: 'मोबाइल टेक लीड · जेन-एआई और ऑन-डिवाइस एमएल · 9+ वर्षों का अनुभव',
    experienceBadge: '9+ वर्षों का अनुभव',
    location: 'श्रीरामपुर, पश्चिम बंगाल, भारत',
    phone: phone,
    email: email,
    linkedInUrl: linkedInUrl,
    githubUrl: githubUrl,
    heroIntro:
        '9+ वर्षों के उत्पादन अनुभव वाले सीनियर एंड्रॉइड और फ़्लटर इंजीनियर। नेटिव एंड्रॉइड (Kotlin, Jetpack Compose), फ़्लटर (Dart, BLoC, Riverpod) और क्लीन आर्किटेक्चर सिस्टम में विशेषज्ञता।',
    aboutMe:
        'मैं 9+ वर्षों के उत्पादन अनुभव के साथ सीनियर एंड्रॉइड और फ़्लटर इंजीनियर हूं। आर्किटेक्चर से लेकर स्टोर रिलीज तक 13 सत्यापित प्रोडक्शन ऐप्स डिलीवर किए हैं। मेरी मुख्य ताकत क्लीन आर्किटेक्चर, ऑफलाइन-फर्स्ट सिंक, और उच्च प्रदर्शन सुनिश्चित करना है।',
    profilePicture: profilePicture,
    resumeAssetPath: resumeAssetPath,
    resumeDownloadFileName: resumeDownloadFileName,
    seoTitle: 'जयजीत दत्ता | सीनियर एंड्रॉइड और फ़्लटर इंजीनियर',
    seoDescription: '9+ वर्षों के अनुभव वाले सीनियर एंड्रॉइड और फ़्लटर इंजीनियर।',
    skillCategories: [
      SkillCategory(
        title: 'जेनरेटिव एआई और ऑन-डिवाइस एमएल',
        iconAsset: 'ai',
        skills: [
          'Gemini API',
          'OpenAI API',
          'ML Kit OCR',
          'ML Kit Face Detection',
          'Image Segmentation',
          'Object Detection',
          'Google Cloud Vision API',
          'LiteRT (TFLite)',
          'MediaPipe Vision',
          'Speech-to-Text',
          'Text-to-Speech',
        ],
      ),
      SkillCategory(
        title: 'भाषाएं और नेटिव एंड्रॉइड',
        iconAsset: 'mobile',
        skills: [
          'Kotlin',
          'Dart',
          'Java',
          'Android SDK',
          'Jetpack Compose',
          'CameraX',
          'Coroutines',
          'Flow',
        ],
      ),
      SkillCategory(
        title: 'आर्किटेक्चर और डीआई',
        iconAsset: 'architecture',
        skills: [
          'Clean Architecture',
          'Multi-Module',
          'MVVM',
          'UDF',
          'Koin',
          'Hilt',
          'RxJava2',
          'LiveData',
        ],
      ),
      SkillCategory(
        title: 'क्रॉस-प्लेटफ़ॉर्म (फ़्लटर)',
        iconAsset: 'state',
        skills: [
          'Flutter',
          'Riverpod',
          'BLoC',
          'Provider',
          'Method Channels',
          'Platform Channels',
        ],
      ),
      SkillCategory(
        title: 'डेटा और स्टोरेज',
        iconAsset: 'storage',
        skills: [
          'Room DB',
          'SQLite',
          'Isar',
          'sqflite',
          'Firebase RTDB',
          'Encrypted SharedPrefs',
          'Offline-First Sync',
        ],
      ),
      SkillCategory(
        title: 'नेटवर्किंग और हार्डवेयर',
        iconAsset: 'networking',
        skills: [
          'Retrofit',
          'RESTful APIs',
          'Firebase FCM',
          'Payment Gateways',
          'ZXing Core (QR)',
          'Bluetooth / BLE',
          'GPS & Location',
          'Foreground Services',
          'NDK / JNI',
        ],
      ),
      SkillCategory(
        title: 'टूल्स और मेथडोलॉजी',
        iconAsset: 'tools',
        skills: [
          'Git',
          'GitHub',
          'GitHub Actions',
          'Bitbucket',
          'CI/CD Pipelines',
          'Postman',
          'Android Studio',
          'Agile / Scrum',
          'Material Design 3',
        ],
      ),
    ],
    experience: [
      ExperienceItem(
        company: 'श्याम स्टील इंडस्ट्रीज लिमिटेड',
        role: 'सीनियर एंड्रॉइड और फ़्लटर डेवलपर',
        period: 'सितंबर 2020 – वर्तमान',
        isCurrent: true,
        highlights: [
          'घरेका पीएमटी, घरेका कंज्यूमर ऐप, परिवार ऐप, बिल्डिस्तान और रिटेल सीआरएम का निर्माण किया।',
          'जावा से कोटलिन और जेटपैक कंपोज़ में माइग्रेशन करके क्रैश दर 20% कम की और प्रदर्शन 20% बढ़ाया।',
        ],
      ),
      ExperienceItem(
        company: 'डीसीसी सर्विसेज प्राइवेट लिमिटेड',
        role: 'एंड्रॉइड डेवलपर (एसोसिएट कंसल्टेंट)',
        period: 'जनवरी 2020 – सितंबर 2020',
        highlights: ['डॉक्टरलाइफ हेल्थकेयर ऐप में अपॉइंटमेंट बुकिंग, पेशेंट रिकॉर्ड और SQLite स्टोरेज विकसित किया (Java, Android SDK, REST APIs)।'],
      ),
      ExperienceItem(
        company: 'मैट्रिक्स मीडिया सॉल्यूशन प्राइवेट लिमिटेड',
        role: 'एंड्रॉइड डेवलपर',
        period: 'नवंबर 2018 – दिसंबर 2019',
        highlights: ['स्टाफर वर्कफोर्स ऐप में कर्मचारी शेड्यूलिंग, रियल-टाइम शिफ्ट ट्रैकिंग और GPS लोकेशन सर्विसेज विकसित कीं (Retrofit, REST APIs)।'],
      ),
      ExperienceItem(
        company: 'नैटिट सॉल्व्ड प्राइवेट लिमिटेड',
        role: 'एंड्रॉइड डेवलपर (जूनियर)',
        period: 'अप्रैल 2017 – नवंबर 2018',
        highlights: ['कैप्टन लॉजिस्टिक्स में Google Maps और बैकग्राउंड लोकेशन ट्रैकिंग तथा मसाज क्लब (massageclub.ca) बुकिंग ऐप बनाया।'],
      ),
    ],
    projects: _verifiedProjects,
    stats: [
      StatItem(value: '9+', label: 'वर्षों का अनुभव'),
      StatItem(value: '13+', label: 'प्रोडक्शन ऐप्स'),
      StatItem(value: '4', label: 'कंपनियां'),
      StatItem(value: '2', label: 'प्लेटफ़ॉर्म (Android + Flutter)'),
      StatItem(value: '50K+', label: 'डाउनलोड'),
      StatItem(value: '99.8%+', label: 'क्रैश-मुक्त दर'),
    ],
    education: [
      EducationItem(
        title: 'मास्टर ऑफ कंप्यूटर एप्लीकेशन (MCA)',
        institution: 'ब्रेनवेयर ग्रुप ऑफ इंस्टीट्यूशन',
        period: '2012 – 2015',
        detail: 'CGPA: 7.23 · प्रथम श्रेणी',
        degreeType: 'स्नातकोत्तर डिग्री',
        location: 'कोलकाता, पश्चिम बंगाल',
        coursework: [
          'उन्नत डेटा संरचनाएं',
          'सॉफ्टवेयर आर्किटेक्चर',
          'वितरित प्रणालियां',
          'ऑब्जेक्ट ओरिएंटेड डिज़ाइन',
          'आरडीबीएमएस और एसक्यूएल',
        ],
      ),
      EducationItem(
        title: 'बैचलर ऑफ कंप्यूटर एप्लीकेशन (BCA)',
        institution: 'मेघनाद साहा इंस्टीट्यूट ऑफ टेक्नोलॉजी',
        period: '2008 – 2011',
        detail: 'CGPA: 7.21 · प्रथम श्रेणी',
        degreeType: 'स्नातक डिग्री',
        location: 'कोलकाता, पश्चिम बंगाल',
        coursework: [
          'सी / सी++ और जावा',
          'एल्गोरिदम और डेटा संरचनाएं',
          'डेटाबेस प्रबंधन प्रणाली',
          'कंप्यूटर नेटवर्किंग',
          'ऑपरेटिंग सिस्टम',
        ],
      ),
      EducationItem(
        title: 'प्रोफेशनल एंड्रॉइड डेवलपर',
        institution: 'ईजॉब इंडिया',
        period: '2016 – 2017',
        isCertification: true,
        degreeType: 'प्रोफेशनल प्रमाणन',
        location: 'कोलकाता, पश्चिम बंगाल',
        coursework: [
          'नेटिव एंड्रॉइड एसडीके',
          'जावा और कोटलिन',
          'एसक्यूएललाइट',
          'रेस्ट एपीआई और नेटवर्किंग',
        ],
      ),
      EducationItem(
        title: 'उच्चतर माध्यमिक (12वीं)',
        institution: 'श्रीरामपुर हाई स्कूल',
        period: '2006 – 2008',
        detail: 'विशुद्ध विज्ञान एवं गणित संकाय',
        degreeType: 'उच्चतर माध्यमिक (12वीं)',
        location: 'श्रीरामपुर, हुगली, पश्चिम बंगाल',
        coursework: [
          'विशुद्ध विज्ञान और गणित',
          'भौतिकी',
          'रसायन विज्ञान',
          'कंप्यूटर विज्ञान',
          'अंग्रेजी',
        ],
      ),
      EducationItem(
        title: 'माध्यमिक (10वीं)',
        institution: 'श्रीरामपुर यूनियन इंस्टीट्यूशन',
        period: '2006',
        detail: 'WBBSE बोर्ड · सामान्य माध्यमिक',
        degreeType: 'माध्यमिक स्कूलिंग (10वीं)',
        location: 'श्रीरामपुर, हुगली, पश्चिम बंगाल',
        coursework: [
          'गणित और विज्ञान',
          'भौतिक विज्ञान',
          'जीवन विज्ञान',
          'भाषा और साहित्य',
          'इतिहास और नागरिक शास्त्र',
        ],
      ),
    ],
    flutterArchitecturePipeline: [
      'फ़्लटर यूआई',
      'बीएलओसी / रिवरपोड',
      'क्लीन आर्किटेक्चर',
      'रेस्ट एपीआई और वेबसॉकेट्स',
      'ऑफलाइन डेटाबेस',
      'प्रोडक्शन रिलीज',
    ],
    androidArchitecturePipeline: [
      'जेटपैक कंपोज़ यूआई',
      'एमवीवीएम आर्किटेक्चर',
      'क्लीन आर्किटेक्चर',
      'कोरुटीन्स और फ्लो',
      'रूम डीबी और एन्क्रिप्टेड प्रेफरेंसेज',
      'प्रोडक्शन रिलीज',
    ],
  );
}
