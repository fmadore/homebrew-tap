cask "live-translation" do
  version "2.6.0"
  sha256 "e1d97bb4b3096b0b1581bc9748adb2a3b5a9383d48d99bd68fe2a8a7ec05fbb4"

  url "https://github.com/fmadore/Live-translation/releases/download/v#{version}/Live.Translation_#{version}_aarch64.dmg"
  name "Live Translation"
  desc "Offline speech subtitles and real-time translation overlay"
  homepage "https://live-translation.frederickmadore.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Live Translation.app"

  zap trash: [
    "~/Library/Application Support/io.github.fmadore.live-translation",
    "~/Library/Caches/io.github.fmadore.live-translation",
    "~/Library/HTTPStorages/io.github.fmadore.live-translation",
    "~/Library/Preferences/io.github.fmadore.live-translation.plist",
    "~/Library/Saved Application State/io.github.fmadore.live-translation.savedState",
    "~/Library/WebKit/io.github.fmadore.live-translation",
  ]
end
