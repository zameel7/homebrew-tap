cask "speaknib" do
  version "0.3.0"
  sha256 "fec31b481aef82f7d240023d3a7feb758a4f2d0ad77509fa53cb5ea51841cbb4"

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
