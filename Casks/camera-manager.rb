cask "camera-manager" do
  version "0.1.0"
  sha256 "1aaaafc39ad3d1d16537252d85e7cdc14a46fc251f2d16d29de1e39304f77a45"

  url "https://github.com/yunixd/camera-manager/releases/download/v#{version}/Camera-Manager-#{version}-arm64.zip"
  name "Camera Manager"
  desc "Shutter count and maintenance tracker for Canon EOS cameras"
  homepage "https://github.com/yunixd/camera-manager"

  depends_on arch: :arm64
  depends_on :macos

  app "Camera Manager.app"

  zap trash: [
    "~/Library/Application Support/dev.local.camera-manager",
    "~/Library/Caches/dev.local.camera-manager",
    "~/Library/WebKit/dev.local.camera-manager",
  ]

  caveats <<~CAVEATS
    Camera Manager is not notarized by Apple, so macOS blocks it the first time.
    Open the app once, then choose Open Anyway in
    System Settings > Privacy & Security.
  CAVEATS
end
