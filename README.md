# WelcomeMessage

CodeCandyTutor 実践「Firebase」コース（2 Remote Config）の最小アプリ。
Remote Config でアプリを出し直さずに文字や設定を変える。

## 動かすには
1. Firebase コンソールで iOS アプリを登録する（Bundle ID: `com.ticklecode.WelcomeMessage`）
2. ダウンロードした `GoogleService-Info.plist` を `WelcomeMessage/` フォルダに入れる（Xcode にドラッグ）
3. Xcode で ▶ 実行

plist が無いと起動時に止まります（`FirebaseApp.configure()`）。

このリポジトリに入っている `GoogleService-Info.plist` は、教材の撮影用の Firebase プロジェクトのものです。
自分のアプリを作るときは、自分の Firebase プロジェクトで登録してダウンロードした plist に差し替えてください。
教材で見せるコードは `WelcomeMessage/ContentView.swift` の 1 ファイルです。
