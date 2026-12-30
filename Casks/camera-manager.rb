cask "camera-manager" do
  version "0.1.3"
  sha256 "98d7ba21d676329455df68ee17fdd77438115683aeb65876e76bfe82ec8ba74a"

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
