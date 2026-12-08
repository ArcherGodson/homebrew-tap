cask "procinspector" do
  version "0.1.0"
  sha256 "9b34b3be19142ff03e1a67e80d7f03d28f73961782e5717939c224f842a4a99d"

  url "https://github.com/ArcherGodson/ProcInspector/releases/download/v#{version}/ProcInspector-#{version}-arm64.dmg"
  name "ProcInspector"
  desc "Native macOS process inspector with live telemetry and deep process info"
  homepage "https://github.com/ArcherGodson/ProcInspector"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "ProcInspector.app"

  zap trash: []
end
