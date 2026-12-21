cask "live-translation" do
  version "2.4.0"
  sha256 "a31d01a0d0308d70a7b3ad58eceec0e4c4a5d754ffda6d0eb6003c04b008e7d3"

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
