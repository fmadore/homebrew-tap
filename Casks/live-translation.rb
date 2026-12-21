cask "live-translation" do
  version "2.5.0"
  sha256 "429379dda63e867d7ba8b599c2718e48dee85a76293e132127a5444c2df9b8dd"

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
