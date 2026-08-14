cask "steady" do
  version "1.0.1"
  sha256 "340272c7b2e45b98c7c9ef3aafe9fd9cf6d365d4714d430c07418651bd2faa36"

  url "https://github.com/AlexW-F/Steady/releases/download/v#{version}/Steady.app.zip"
  name "Steady"
  desc "Motion-comfort overlay that reduces 3D motion sickness in games"
  homepage "https://github.com/AlexW-F/Steady"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Steady.app"

  zap trash: [
    "~/Library/Preferences/com.steady.overlay.plist",
    "~/Library/Saved Application State/com.steady.overlay.savedState",
  ]
end
