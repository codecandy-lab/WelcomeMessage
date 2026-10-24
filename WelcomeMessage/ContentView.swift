//
//  ContentView.swift
//  WelcomeMessage
//

import FirebaseRemoteConfig
import SwiftUI

struct ContentView: View {
    // 画面に出す値。最初はアプリに書いたデフォルトで、取れたら Remote Config の値に変わる
    @State private var message = "こんにちは！"
    @State private var showsCampaign = false
    @State private var status = "まだ取りに行っていません"

    private let config = RemoteConfig.remoteConfig()

    var body: some View {
        VStack(spacing: 24) {
            if showsCampaign {
                // Bool のパラメータで、帯を出すかどうかを切り替える
                Text("🎉 キャンペーン中")
                    .font(.headline)
                    .padding(8)
                    .frame(maxWidth: .infinity)
                    .background(.yellow.opacity(0.3))
                    .clipShape(.rect(cornerRadius: 8))
            }

            Text(message)
                .font(.largeTitle)
                .multilineTextAlignment(.center)

            Button("取り直す") {
                Task { await fetch() }
            }
            .buttonStyle(.borderedProminent)

            Text(status)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
        .task {
            setDefaults()
            await fetch()
            listenForUpdates()
        }
    }

    /// 1. デフォルトを決める。圏外・初回起動でも、この値で動く
    private func setDefaults() {
        config.setDefaults([
            "welcome_message": "こんにちは！" as NSString,
            "show_campaign": NSNumber(value: false)
        ])
        #if DEBUG
        // 開発中は何度でも取りに行けるようにする（ふつうは 12 時間に 1 回）
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0
        config.configSettings = settings
        #endif
    }

    /// 2. コンソールの値を取ってきて（fetch）、使える状態にする（activate）
    private func fetch() async {
        do {
            let result = try await config.fetchAndActivate()
            apply()
            status = result == .successFetchedFromRemote ? "コンソールの値を取ってきました" : "前に取った値を使っています"
        } catch {
            status = "取れませんでした: \(error.localizedDescription)"
        }
    }

    /// 3. コンソールで値を変えたら、アプリを起動したままでも届く（リアルタイム更新）
    private func listenForUpdates() {
        config.addOnConfigUpdateListener { _, error in
            guard error == nil else { return }
            config.activate { _, _ in
                Task { @MainActor in
                    apply()
                    status = "コンソールの変更が届きました"
                }
            }
        }
    }

    /// 取ってきた値を画面に反映する
    private func apply() {
        message = config["welcome_message"].stringValue
        showsCampaign = config["show_campaign"].boolValue
    }
}

#Preview {
    ContentView()
}
