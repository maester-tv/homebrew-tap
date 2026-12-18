cask "wren" do
  version "0.11.1"
  sha256 "293244e10510817b1cbba10fad6599d53b56b2bd4b38eda7243380e7c13e8dd5"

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
