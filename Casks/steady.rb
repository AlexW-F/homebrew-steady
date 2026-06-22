cask "steady" do
  version "1.0"
  sha256 "b8b427679ef261f313932f8c276c8250960c1e27654ed21c59ed6a88e73e4d7c"

  url "https://github.com/AlexW-F/Steady/releases/download/v#{version}/Steady.app.zip"
  name "Steady"
  desc "Motion-comfort overlay that reduces 3D motion sickness in games"
  homepage "https://github.com/AlexW-F/Steady"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Steady.app"

  zap trash: [
    "~/Library/Preferences/com.steady.overlay.plist",
    "~/Library/Saved Application State/com.steady.overlay.savedState",
  ]
end
