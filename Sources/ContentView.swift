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
    @State private var showCredits: Bool = false
    @State private var showPMPicker: Bool = false

    @State private var isJailbreaking: Bool = false
    @State private var isRebooting: Bool = false
    @State private var progress: Double = 0.0
    @State private var logs: [String] = []
    @State private var currentStage: String = "Initializing..."

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.02, green: 0.14, blue: 0.16),
                    Color(red: 0.04, green: 0.25, blue: 0.27),
                    Color(red: 0.01, green: 0.07, blue: 0.09)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            Circle()
                .fill(Color(red: 0.08, green: 0.65, blue: 0.62).opacity(0.22))
                .frame(width: 340, height: 340)
                .blur(radius: 100)
                .offset(y: -140)

            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 10) {
                    Text("Dopamine")
                        .font(.system(size: 44, weight: .bold, design: .default))
                        .foregroundColor(.white)
                        .tracking(-0.5)

                    Text("Version 3.0 • iPhone14,5, iOS 27.2.1")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(.white.opacity(0.65))

                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(Color(red: 0.25, green: 0.88, blue: 0.75))
                            .font(.system(size: 13))
                        Text("Supported (iOS 17.0 – 27.2.1)")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(Color(red: 0.25, green: 0.88, blue: 0.75))
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(20)
                    .padding(.top, 4)
                }

                Spacer()
                Spacer()

                if isJailbreaking {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text(currentStage)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.white)
                            Spacer()
                            Text("\(Int(progress * 100))%")
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundColor(.white.opacity(0.6))
                        }

                        ProgressView(value: progress)
                            .tint(Color(red: 0.20, green: 0.85, blue: 0.75))

                        ScrollView {
                            VStack(alignment: .leading, spacing: 3) {
                                ForEach(Array(logs.enumerated()), id: \.offset) { _, line in
                                    Text(line)
                                        .font(.system(size: 11, design: .monospaced))
                                        .foregroundColor(line.contains("[+]") ? Color(red: 0.3, green: 0.95, blue: 0.75) : .white.opacity(0.8))
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .frame(height: 150)
                    }
                    .padding(16)
                    .background(Color.black.opacity(0.35))
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                    )
                    .padding(.horizontal, 24)
                    .padding(.bottom, 28)
                }
                if !isJailbreaking {
                    VStack(spacing: 12) {
                        Button(action: { showPMPicker = true }) {
                            HStack(spacing: 8) {
                                Image(systemName: "lock.open")
                                    .font(.system(size: 17, weight: .medium))
                                Text("Jailbreak")
                                    .font(.system(size: 18, weight: .semibold))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(Color.white.opacity(0.14))
                            .foregroundColor(.white)
                            .cornerRadius(14)
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.white.opacity(0.25), lineWidth: 1)
                            )
                        }

                        HStack(spacing: 12) {
                            Button(action: { showSettings = true }) {
                                HStack(spacing: 6) {
                                    Image(systemName: "gearshape")
                                    Text("Settings")
                                }
                                .font(.system(size: 15, weight: .medium))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 13)
                                .background(Color.white.opacity(0.08))
                                .foregroundColor(.white.opacity(0.9))
                                .cornerRadius(14)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                                )
                            }

                            Button(action: { showCredits = true }) {
                                HStack(spacing: 6) {
                                    Image(systemName: "info.circle")
                                    Text("Credits")
                                }
                                .font(.system(size: 15, weight: .medium))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 13)
                                .background(Color.white.opacity(0.08))
                                .foregroundColor(.white.opacity(0.9))
                                .cornerRadius(14)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                                )
                            }
                        }
                    }
                    .padding(.horizontal, 28)
                    .padding(.bottom, 34)
                }
            }

            if isRebooting {
                ZStack {
                    Color.black.ignoresSafeArea()
                    VStack(spacing: 14) {
                        ProgressView().tint(.white).scaleEffect(1.2)
                        Text("Userspace Reboot...")
                            .font(.system(size: 14, weight: .medium, design: .monospaced))
                            .foregroundColor(.white.opacity(0.75))
                    }
                }
            }
        }
        .confirmationDialog("Select Package Manager", isPresented: $showPMPicker, titleVisibility: .visible) {
            Button("Sileo") {
                selectedPM = .sileo
                startFakeJailbreak()
            }
            Button("Zebra") {
                selectedPM = .zebra
                startFakeJailbreak()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Choose which package manager you want to install.")
        }
        .sheet(isPresented: $showSettings) {
            NavigationView {
                Form {
                    Section(header: Text("Exploit")) {
                        Picker("Kernel / SPTM Exploit", selection: $selectedExploit) {
                            ForEach(ExploitType.allCases) { exp in
                                Text(exp.rawValue).tag(exp)
                            }
                        }
                    }
                    Section(header: Text("Options")) {
                        Toggle("Tweak Injection", isOn: $tweakInjection)
                        Toggle("Verbose Logs", isOn: $verboseLogs)
                    }
                    Section(footer: Text("iPhone14,5 • iOS 27.2.1 (Supported: 17.0 – 27.2.1)")) {
                        Button("Reset Jailbreak Environment") {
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
        .sheet(isPresented: $showCredits) {
            NavigationView {
                List {
                    Section(header: Text("Original Concept & UI")) {
                        Text("opa334 — Dopamine Lead Developer")
                        Text("yro1ec — Visualization")
                    }
                    Section(header: Text("Exploits & Bypasses")) {
                        Text("Titan / ClearSword / momentarius (iOS 17.0 – 27.2.1)")
                        Text("ElleKit — Tweak Injection")
                    }
                }
                .navigationTitle("Credits")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Done") { showCredits = false }
                    }
                }
            }
            .preferredColorScheme(.dark)
        }
    }

    private func startFakeJailbreak() {
        withAnimation(.easeInOut(duration: 0.25)) {
            isJailbreaking = true
            logs.removeAll()
            progress = 0.0
        }
        let expName = selectedExploit.rawValue
        let pmName = selectedPM.rawValue
        let pmDeb = pmName.lowercased() + ".deb"
        let steps: [(Double, Double, String, String)] = [
            (0.4, 0.14, "Exploiting Kernel...", "[*] Launching " + expName + " on iPhone14,5 (iOS 27.2.1)"),
            (1.2, 0.30, "Bypassing SPTM...", "[+] Kernel r/w primitives achieved"),
            (2.1, 0.48, "Bypassing PAC...", "[+] Hardware mitigations bypassed"),
            (3.0, 0.66, "Bootstrapping...", "[*] Extracting rootless bootstrap to /var/jb"),
            (3.9, 0.84, "Installing " + pmName + "...", "[*] Installing " + pmDeb + "..."),
            (4.8, 0.96, "Finalizing...", tweakInjection ? "[+] ElleKit loaded" : "[*] Safe Mode active"),
            (5.5, 1.00, "Rebooting Userspace...", "[+] Done! Rebooting userspace...")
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
        DispatchQueue.main.asyncAfter(deadline: .now() + 6.2) {
            withAnimation(.easeInOut(duration: 0.35)) { self.isRebooting = true }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 7.8) {
            withAnimation(.easeInOut(duration: 0.35)) {
                self.isRebooting = false
                self.isJailbreaking = false
            }
        }
    }
}
