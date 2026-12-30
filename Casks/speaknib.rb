cask "speaknib" do
  version "0.2.0"
  sha256 "a25207ced8b8c39a4ec8ff3d7fba989f9e28e04c60c5ea63f3c07ad557af7a31"

  url "https://github.com/zameel7/speaknib/releases/download/v#{version}/Speaknib_#{version}_aarch64.dmg"
  name "Speaknib"
  desc "Offline dictation into any app, and transcription of calls and files"
  homepage "https://speaknib.com/"

  livecheck do
    url :url
    strategy :github_releases do |json|
      json.map { |release| release["tag_name"]&.delete_prefix("v") }
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Speaknib.app"

  zap trash: [
    "~/Library/Application Support/com.speaknib.www",
    "~/Library/Application Support/dev.zameel.speaknib",
    "~/Library/Caches/com.speaknib.www",
    "~/Library/Caches/dev.zameel.speaknib",
    "~/Library/Preferences/com.speaknib.www.plist",
    "~/Library/Preferences/dev.zameel.speaknib.plist",
    "~/Library/WebKit/com.speaknib.www",
    "~/Library/WebKit/dev.zameel.speaknib",
  ]
end
