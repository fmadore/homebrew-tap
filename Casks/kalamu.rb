cask "kalamu" do
  version "1.16.0"
  sha256 "25c79744d198d7d3cf875f0e5c12066cc57c57e814885b32b1f677a9b9b94cee"

  url "https://github.com/fmadore/Kalamu/releases/download/v#{version}/Kalamu_#{version}_aarch64.dmg",
      verified: "github.com/fmadore/Kalamu/"
  name "Kalamu"
  desc "Read scans, transcribe interviews and analyse texts with AI models or offline"
  homepage "https://kalamu.frederickmadore.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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
