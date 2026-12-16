cask "wren" do
  version "0.11.0"
  sha256 "b4cf436fd16308bee0c54e163e8498cb4ddf4d669e593039655126813ff0614b"

  url "https://github.com/codebend3r/maester/releases/download/v#{version}/wren-#{version}-arm64.dmg"
  name "Wren"
  desc "Music from a Raven server"
  homepage "https://maester.tv/wren/"

  # Only three-number tags carry the app; the vX.Y.Z.N build tags have no assets.
  livecheck do
    url :url
    regex(/^v?(\d+\.\d+\.\d+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Wren.app"

  zap trash: [
    "~/Library/Application Support/Wren",
    "~/Library/Preferences/io.github.codebend3r.wren.plist",
    "~/Library/Saved Application State/io.github.codebend3r.wren.savedState",
  ]
end
