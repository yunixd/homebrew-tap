class CameraManager < Formula
  desc "Shutter count and maintenance tracker for Canon EOS cameras"
  homepage "https://github.com/yunixd/camera-manager"
  url "https://github.com/yunixd/camera-manager.git",
      tag:      "v0.1.3",
      revision: "dcd527dddaece3827f633d5fe5effc0578243922"
  license "MIT"

  depends_on "node" => :build
  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on :macos

  def install
    system "npm", "ci"
    system "npm", "run", "build"
    # The Tauri CLI watches files, which the build sandbox forbids, so the app is
    # built with cargo and put together here
    system "cargo", "build", "--release", "--locked",
           "-p", "camera-manager", "--features", "tauri/custom-protocol"

    app = prefix/"Camera Manager.app"
    (app/"Contents/MacOS").install "target/release/camera-manager"

    iconset = buildpath/"icon.iconset"
    iconset.mkpath
    [16, 32, 128, 256, 512].each do |size|
      { "" => size, "@2x" => size * 2 }.each do |suffix, pixels|
        system "sips", "-z", pixels.to_s, pixels.to_s, "src-tauri/icons/icon.png",
               "--out", iconset/"icon_#{size}x#{size}#{suffix}.png"
      end
    end
    (app/"Contents/Resources").mkpath
    system "iconutil", "-c", "icns", iconset, "-o", app/"Contents/Resources/icon.icns"

    (app/"Contents/Info.plist").write <<~XML
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0">
      <dict>
        <key>CFBundleName</key><string>Camera Manager</string>
        <key>CFBundleDisplayName</key><string>Camera Manager</string>
        <key>CFBundleIdentifier</key><string>dev.local.camera-manager</string>
        <key>CFBundleExecutable</key><string>camera-manager</string>
        <key>CFBundleIconFile</key><string>icon.icns</string>
        <key>CFBundlePackageType</key><string>APPL</string>
        <key>CFBundleShortVersionString</key><string>#{version}</string>
        <key>CFBundleVersion</key><string>#{version}</string>
        <key>NSHighResolutionCapable</key><true/>
      </dict>
      </plist>
    XML
    system "codesign", "--force", "--sign", "-", app
  end

  def caveats
    <<~EOS
      To add the app to Applications (needed once; updates keep the link):
        ln -sfn "#{opt_prefix}/Camera Manager.app" /Applications/

      Remove that link after uninstalling. Records stay in
      ~/Library/Application Support/dev.local.camera-manager
    EOS
  end

  test do
    assert_path_exists prefix/"Camera Manager.app/Contents/MacOS"
  end
end
