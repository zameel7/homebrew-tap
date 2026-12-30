cask "speaknib" do
  version "0.1.0"
  sha256 "b09d8ae105c01c5f0dd2932b065cf714f27a10a5144135e5215f5d628280618e"

  url "https://github.com/zameel7/speaknib/releases/download/v#{version}/Speaknib_#{version}_aarch64.dmg",
      verified: "github.com/zameel7/speaknib/"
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
    "~/Library/Application Support/dev.zameel.speaknib",
    "~/Library/Caches/dev.zameel.speaknib",
    "~/Library/Preferences/dev.zameel.speaknib.plist",
    "~/Library/WebKit/dev.zameel.speaknib",
  ]
end
