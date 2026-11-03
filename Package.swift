// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "IDMPhotoBrowser",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "IDMPhotoBrowser",
            targets: ["IDMPhotoBrowser"]
        ),
        .library(name: "pop", targets: ["pop"]),
    ],
    dependencies: [
        .package(url: "https://github.com/SDWebImage/SDWebImage.git", from: "5.1.0"),
        .package(url: "https://github.com/Mobiel-Bekeken/DACircularProgress.git", from: "2.3.3"),
    ],
    targets: [
        .target(
            name: "pop",
            path: "Vendor/pop",
            exclude: ["LICENSE", "PATENTS", "README.md"],
            sources: [
                "pop/POPAnimatableProperty.mm",
                "pop/POPAnimation.mm",
                "pop/POPAnimationEvent.mm",
                "pop/POPAnimationExtras.mm",
                "pop/POPAnimationRuntime.mm",
                "pop/POPAnimationTracer.mm",
                "pop/POPAnimator.mm",
                "pop/POPBasicAnimation.mm",
                "pop/POPCGUtils.mm",
                "pop/POPCustomAnimation.mm",
                "pop/POPDecayAnimation.mm",
                "pop/POPGeometry.mm",
                "pop/POPLayerExtras.mm",
                "pop/POPMath.mm",
                "pop/POPPropertyAnimation.mm",
                "pop/POPSpringAnimation.mm",
                "pop/POPVector.mm",
                "pop/WebCore/TransformationMatrix.cpp"
            ],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include"),
                .headerSearchPath("pop/WebCore")
            ]
        ),
        .target(
            name: "IDMPhotoBrowser",
            dependencies: [
                .product(name: "DACircularProgress", package: "DACircularProgress"),
                .product(name: "SDWebImage", package: "SDWebImage"),
                "pop"
            ],
            path: ".",
            sources: [
                "Classes/IDMCaptionView.m",
                "Classes/IDMPhoto.m",
                "Classes/IDMPhotoBrowser.m",
                "Classes/IDMTapDetectingImageView.m",
                "Classes/IDMTapDetectingView.m",
                "Classes/IDMUtils.m",
                "Classes/IDMZoomingScrollView.m"
            ],
            resources: [
                .copy("Classes/IDMPBLocalizations.bundle"),
                .copy("Classes/IDMPhotoBrowser.bundle")
            ],
            publicHeadersPath: "Headers",
            linkerSettings: [
                .linkedFramework("MessageUI"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("MobileCoreServices"),
                .linkedFramework("Security"),
            ]
        )
    ]
)
