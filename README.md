<div align="center">
  <img src="./IMG_1076.webp" width="120" height="120" alt="Dopamine Logo" />
  <h1>Dopamine (iOS 17.0 – 27.2.1)</h1>
  <p><strong>Rootless Jailbreak Visual Interface & Interactive Environment for arm64e Devices</strong></p>
  <p><strong>Visualization: yro1ec</strong></p>
  <p>
    <code>iOS 17.0 – 27.2.1</code> •
    <code>arm64e (Apple A15)</code> •
    <code>SwiftUI</code> •
    <code>Sileo & Zebra</code>
  </p>
</div>

---

## Overview

**Dopamine** is a modern, sleek, rootless jailbreak interface designed specifically for **arm64e** devices (such as the **iPhone 13 / iPhone14,5** powered by the Apple A15 Bionic chip) running firmware versions from **iOS 17.0 up to iOS 27.2.1**.

This repository houses a lightweight, native **SwiftUI** implementation that faithfully recreates the signature deep-teal aesthetic, translucent frosted-glass controls, package manager selection workflow, and real-time console logging of the Dopamine environment. It is engineered to compile seamlessly into an unsigned `.ipa` package via **GitHub Actions** without requiring a local macOS workstation.

---

## Key Features

- **Extended Firmware Support Display:** Configured out of the box to recognize and display compatibility for **iOS 17.0 – 27.2.1** on `arm64e` hardware (`iPhone14,5`).
- **Authentic Deep-Teal Interface:** Built with multi-layered linear gradients, ambient radial glows, and bordered translucent buttons modeled after the official Dopamine 2.x/3.x user interface.
- **Interactive Package Manager Selection:** Prompts the user to choose between **Sileo** and **Zebra** prior to initializing the bootstrap sequence, mimicking the native first-run experience.
- **Configurable Exploit Chains:** Includes an integrated **Settings** sheet allowing users to toggle between simulated kernel and hardware mitigation bypass chains (**Titan SPTM**, **ClearSword**, and **momentarius**), control **Tweak Injection (ElleKit)**, and enable or disable **Verbose Logs**.
- **Real-Time Console Output & Userspace Reboot:** Features a live scrolling terminal log view with color-coded status indicators (`[*]`, `[+]`), an animated progress bar, and a smooth **Userspace Reboot** transition upon completion.
- **Automated Cloud IPA Compilation:** Includes a pre-configured `.github/workflows/build.yml` pipeline using **XcodeGen** and `xcodebuild` to produce a ready-to-sign `.ipa` artifact on every push.

---

## Architecture & Project Structure

```text
Dopamine-visual/
├── .github/
│   └── workflows/
│       └── build.yml          # Automated macOS CI/CD workflow to generate the .ipa
├── Sources/
│   ├── DopamineApp.swift      # Main SwiftUI application entry point (Dark Mode enforced)
│   └── ContentView.swift      # Core UI, settings modal, package picker & log engine
├── IMG_1076.webp              # Application logo asset
├── project.yml                # XcodeGen specification for automatic project generation
└── README.md                  # Project documentation
```

---

## How to Build & Install

### 1. Automated Build via GitHub Actions
1. Navigate to the **Actions** tab at the top of the repository.
2. Select the **Build Unsigned IPA** workflow and wait for the latest commit build to finish.
3. Once the build completes with a green checkmark, scroll down to the **Artifacts** section and download **`Dopamine_27.2.1`**.

### 2. Sideloading onto iOS
1. Extract the downloaded `.zip` archive using the built-in **Files** app on your iPhone to reveal `Dopamine_27.2.1.ipa`.
2. Import the `.ipa` into your preferred signing utility (**E-Sign**, **SideStore**, **AltStore**, or **LiveContainer**).
3. Sign the application with your developer certificate and install it onto your home screen.

---

## Disclaimer

> **Note:** This project is an independent **visual UI concept and interactive simulator** built for educational, testing, and demonstration purposes. It does not contain actual kernel exploits, SPTM/PAC bypasses, or privilege escalation payloads, and it does not modify system partitions on iOS 27.2.1.

---

<div align="center">
  <sub>Inspired by <strong>opa334</strong> • Visualization: <strong>yro1ec</strong> • Built with SwiftUI & GitHub Actions</sub>
</div>
