// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKLoRaWAN-AD",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "MKLoRaWAN-ADSDK", targets: ["MKLoRaWAN-ADSDK"]),
        .library(name: "MKLoRaWAN-AD", targets: ["MKLoRaWAN-AD"]),
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.19"),
        .package(url: "https://github.com/ccgus/fmdb.git", from: "2.7.0"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.17"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/LoRaCommonModule.git", from: "0.1.17"),
        .package(url: "https://github.com/nordicsemi/IOS-DFU-Library.git", from: "4.17.0"),
        .package(url: "git@120.27.8.241:MokoTest/MKIoTDM_iOS.git", from: "0.1.9"),
    ],
    targets: [
        .target(
            name: "MKLoRaWAN-ADSDK",
            dependencies: ["MKBaseBleModule"],
            path: "MKLoRaWAN-AD/Classes/SDK",
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("CoreBluetooth")]
        ),
        .target(
            name: "MKLoRaWAN-AD",
            dependencies: [
                "MKLoRaWAN-ADSDK",
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                .product(name: "FMDB", package: "fmdb"),
                .product(name: "MKLoRaCommonModule", package: "LoRaCommonModule"),
                .product(name: "NordicDFU", package: "ios-dfu-library"),
                .product(name: "MKIotDMApp", package: "mkiotdm_ios"),
            ],
            path: "MKLoRaWAN-AD",
            exclude: ["Classes/SDK"],
            sources: ["Classes"],
            resources: [.process("Assets")],
            cSettings: [
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/ConnectModule"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/DatabaseManager/LogDatabase"),
                .headerSearchPath("Classes/DatabaseManager/SyncDatabase"),
                .headerSearchPath("Classes/Expand/TextButtonCell"),
                .headerSearchPath("Classes/Functions/AboutPage/Controller"),
                .headerSearchPath("Classes/Functions/AlarmReportSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/AlarmTypeSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/AlarmTypeSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/AlarmTypeSettingsPage/View"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Controller"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Model"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/View"),
                .headerSearchPath("Classes/Functions/BleSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/BleSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/BleSettingsPage/View"),
                .headerSearchPath("Classes/Functions/DebuggerPage/Controller"),
                .headerSearchPath("Classes/Functions/DebuggerPage/View"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Model"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Model"),
                .headerSearchPath("Classes/Functions/GeneralPage/Controller"),
                .headerSearchPath("Classes/Functions/GeneralPage/Model"),
                .headerSearchPath("Classes/Functions/IndicatorSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/IndicatorSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaApplicationPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaApplicationPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaPage/Model"),
                .headerSearchPath("Classes/Functions/MessageTypePage/Controller"),
                .headerSearchPath("Classes/Functions/MessageTypePage/Model"),
                .headerSearchPath("Classes/Functions/OnOffSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/OnOffSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/SelftestPage/Controller"),
                .headerSearchPath("Classes/Functions/SelftestPage/Model"),
                .headerSearchPath("Classes/Functions/SelftestPage/View"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
                .headerSearchPath("Classes/Functions/UpdatePage/Controller"),
                .headerSearchPath("Classes/Functions/UpdatePage/Model"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
