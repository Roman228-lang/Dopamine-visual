import SwiftUI

enum PackageManager: String, CaseIterable, Identifiable {
    case sileo = "Sileo"
    case zebra = "Zebra"
    var id: String { rawValue }
}

enum ExploitType: String, CaseIterable, Identifiable {
    case titan = "Titan (SPTM)"
    case clearSword = "ClearSword"
    case momentarius = "momentarius"
    var id: String { rawValue }
}

struct ContentView: View {
    @State private var selectedPM: PackageManager = .sileo
    @State private var selectedExploit: ExploitType = .titan
    @State private var verboseLogs: Bool = true
    @State private var tweakInjection: Bool = true
    @State private var showSettings: Bool = false
    @State private var isJailbreaking: Bool = false
    @State private var isRebooting: Bool = false
    @State private var progress: Double = 0.0
    @State private var logs: [String] = []
    @State private var currentStage: String = "Ready"

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.07, green: 0.09, blue: 0.18),
                    Color(red: 0.14, green: 0.08, blue: 0.26),
                    Color(red: 0.04, green: 0.05, blue: 0.10)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(Color.purple.opacity(0.22))
                .frame(width: 320, height: 320)
                .blur(radius: 90)
                .offset(x: -90, y: -220)

            Circle()
                .fill(Color.blue.opacity(0.2))
                .frame(width: 300, height: 300)
                .blur(radius: 90)
                .offset(x: 110, y: 240)

            VStack(spacing: 20) {
                VStack(spacing: 6) {
                    Text("Dopamine")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.white, Color.white.opacity(0.75)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                    Text("iOS 17.0 – 27.2.1 • Rootless")
                        .font(.system(size: 14, weight: .medium, design: .monospaced))
                        .foregroundColor(Color.white.opacity(0.6))
                }
                .padding(.top, 28)

                VStack(spacing: 12) {
                    infoRow(title: "Device", value: "iPhone 13 (iPhone14,5)")
                    Divider().background(Color.white.opacity(0.1))
                    infoRow(title: "Architecture", value: "arm64e (Apple A15)")
                    Divider().background(Color.white.opacity(0.1))
                    infoRow(title: "Firmware", value: "iOS 27.2.1 (Supported)", highlight: true)
                    Divider().background(Color.white.opacity(0.1))
                    infoRow(title: "Exploit", value: selectedExploit.rawValue)
                }
                .padding(16)
                .background(.ultraThinMaterial)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.12), lineWidth: 1)
                )
                .padding(.horizontal, 20)

                if !isJailbreaking {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("PACKAGE MANAGER")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.white.opacity(0.5))
                            .padding(.leading, 4)
                        Picker("Package Manager", selection: $selectedPM) {
                            ForEach(PackageManager.allCases) { pm in
                                Text(pm.rawValue).tag(pm)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    .padding(.horizontal, 20)
                }

                if isJailbreaking {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            ProgressView().tint(.white).scaleEffect(0.85)
                            Text(currentStage)
                                .font(.system(size: 13, weight: .semibold, design: .monospaced))
                                .foregroundColor(.white)
                            Spacer()
                            Text("\(Int(progress * 100))%")
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundColor(.white.opacity(0.6))
                        }
                        ProgressView(value: progress)
                            .tint(Color(red: 0.55, green: 0.45, blue: 1.0))
                        ScrollView {
                            VStack(alignment: .leading, spacing: 4) {
                                ForEach(Array(logs.enumerated()), id: \.offset) { _, line in
                                    Text(line)
                                        .font(.system(size: 11, design: .monospaced))
                                        .foregroundColor(line.contains("[+]") ? .green : (line.contains("[*]") ? .cyan : .white.opacity(0.85)))
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .frame(height: 170)
                    }
                    .padding(16)
                    .background(Color.black.opacity(0.45))
                    .cornerRadius(18)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                }

                Spacer()
                if !isJailbreaking {
                    VStack(spacing: 12) {
                        Button(action: startFakeJailbreak) {
                            HStack(spacing: 10) {
                                Image(systemName: "lock.open.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("Jailbreak")
                                    .font(.system(size: 19, weight: .bold, design: .rounded))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.42, green: 0.35, blue: 0.95),
                                        Color(red: 0.62, green: 0.28, blue: 0.88)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(18)
                            .shadow(color: Color.purple.opacity(0.4), radius: 12, y: 6)
                        }

                        Button(action: { showSettings = true }) {
                            HStack(spacing: 6) {
                                Image(systemName: "gearshape.fill")
                                Text("Settings")
                            }
                            .font(.system(size: 15, weight: .medium))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 13)
                            .background(.ultraThinMaterial)
                            .foregroundColor(.white.opacity(0.85))
                            .cornerRadius(16)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 16)
                }

                Text("opa334 • Credits • Build 3.0-27.2.1")
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.35))
                    .padding(.bottom, 12)
            }

            if isRebooting {
                ZStack {
                    Color.black.ignoresSafeArea()
                    VStack(spacing: 16) {
                        ProgressView().tint(.white).scaleEffect(1.3)
                        Text("Userspace Reboot...")
                            .font(.system(size: 15, weight: .medium, design: .monospaced))
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
            }
        }
        .sheet(isPresented: $showSettings) {
            NavigationView {
                Form {
                    Section(header: Text("Exploit Selection")) {
                        Picker("Kernel / SPTM Exploit", selection: $selectedExploit) {
                            ForEach(ExploitType.allCases) { exp in
                                Text(exp.rawValue).tag(exp)
                            }
                        }
                    }
                    Section(header: Text("Jailbreak Options")) {
                        Toggle("Tweak Injection", isOn: $tweakInjection)
                        Toggle("Verbose Logs", isOn: $verboseLogs)
                    }
                    Section(footer: Text("Target: iPhone14,5 (A15) running iOS 27.2.1. Supported range patched to 17.0 – 27.2.1.")) {
                        Button("Reset Environment") {
                            logs.removeAll()
                            progress = 0
                            isJailbreaking = false
                            showSettings = false
                        }
                        .foregroundColor(.red)
                    }
                }
                .navigationTitle("Settings")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Done") { showSettings = false }
                    }
                }
            }
            .preferredColorScheme(.dark)
        }
    }

    private func infoRow(title: String, value: String, highlight: Bool = false) -> some View {
        HStack {
            Text(title).font(.system(size: 14)).foregroundColor(.white.opacity(0.6))
            Spacer()
            Text(value)
                .font(.system(size: 14, weight: .semibold, design: .monospaced))
                .foregroundColor(highlight ? .green : .white)
        }
    }

    private func startFakeJailbreak() {
        withAnimation(.easeInOut(duration: 0.3)) {
            isJailbreaking = true
            logs.removeAll()
            progress = 0.0
        }
        let expName = selectedExploit.rawValue
        let pmName = selectedPM.rawValue
        let pmDeb = pmName.lowercased() + ".deb"
        let steps: [(Double, Double, String, String)] = [
            (0.4, 0.12, "Initializing...", "[*] Starting Dopamine 3.0 on iPhone14,5 (iOS 27.2.1)"),
            (1.1, 0.25, "Exploiting Kernel...", "[*] Running " + expName + " exploit chain..."),
            (2.0, 0.42, "Bypassing PPL/SPTM...", "[+] Kernel read/write primitives acquired at 0xfffffff007004000"),
            (2.9, 0.58, "Bypassing PAC...", "[+] SPTM & PAC hardware mitigation bypassed"),
            (3.7, 0.72, "Mounting Rootless...", "[*] Extracting bootstrap-iphoneos-arm64.tar.zst to /var/jb"),
            (4.5, 0.86, "Installing " + pmName + "...", "[*] Unpacking " + pmDeb + " & rebuilding icon cache..."),
            (5.3, 0.96, "Finalizing...", tweakInjection ? "[+] ElleKit tweak injection initialized" : "[*] Tweak injection skipped by user"),
            (6.0, 1.00, "Done", "[+] Jailbreak succeeded! Triggering userspace reboot...")
        ]
        for step in steps {
            DispatchQueue.main.asyncAfter(deadline: .now() + step.0) {
                withAnimation {
                    self.progress = step.1
                    self.currentStage = step.2
                    if self.verboseLogs || step.3.contains("[+]") {
                        self.logs.append(step.3)
                    }
                }
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 6.8) {
            withAnimation(.easeInOut(duration: 0.4)) { self.isRebooting = true }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 8.6) {
            withAnimation(.easeInOut(duration: 0.4)) {
                self.isRebooting = false
                self.isJailbreaking = false
            }
        }
    }
}
