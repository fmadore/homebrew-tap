cask "kalamu" do
  version "2.0.0"
  sha256 "841b8a85fe2d77d4278f3189aa9690fa608d44da35adbaee7e8f9fd8d77a320c"

  url "https://github.com/fmadore/Kalamu/releases/download/v#{version}/Kalamu_#{version}_aarch64.dmg"
  name "Kalamu"
  desc "Read scans, transcribe interviews and analyse texts with AI models or offline"
  homepage "https://kalamu.frederickmadore.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kalamu.app"
  binary "#{appdir}/Kalamu.app/Contents/MacOS/kalamu-cli"

  zap trash: [
    "~/Library/Application Support/io.github.fmadore.kalamu",
    "~/Library/Application Support/Kalamu location.json",
    "~/Library/Application Support/Kalamu",
    "~/Library/Caches/io.github.fmadore.kalamu",
    "~/Library/HTTPStorages/io.github.fmadore.kalamu",
    "~/Library/Logs/io.github.fmadore.kalamu",
    "~/Library/Logs/Kalamu",
    "~/Library/Preferences/io.github.fmadore.kalamu.plist",
    "~/Library/Saved Application State/io.github.fmadore.kalamu.savedState",
    "~/Library/WebKit/io.github.fmadore.kalamu",
  ]
end
