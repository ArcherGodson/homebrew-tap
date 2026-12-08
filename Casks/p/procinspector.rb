cask "procinspector" do
  version "0.1.0"
  sha256 "201d4654720f4d0c8cecab2a74db1a2864c66f2db81ef98a984649b05f3907e4"

  url "https://github.com/ArcherGodson/ProcInspector/releases/download/v#{version}/ProcInspector-#{version}-arm64.dmg"
  name "ProcInspector"
  desc "Native macOS process inspector with live telemetry and deep process info"
  homepage "https://github.com/ArcherGodson/ProcInspector"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm

  app "ProcInspector.app"

  zap trash: []
end
