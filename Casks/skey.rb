cask "skey" do
  version "0.2.0"
  sha256 "4f963c19c999826ae5652c2847d6428eb5c8880489641ac40e3aa327e8299dcc"

  url "https://github.com/wyarniko/skey/releases/download/v#{version}/skey-v#{version}-macos-arm64.zip"
  name "skey"
  desc "Keyboard-driven mouse control: hints, search, scroll, grid, free mode"
  homepage "https://github.com/wyarniko/skey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "skey.app"
  binary "#{appdir}/skey.app/Contents/MacOS/skeyctl"

  # The release is ad-hoc signed and not notarized, so Gatekeeper would block the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/skey.app"]
  end

  uninstall quit: "dev.skey.app"

  zap trash: "~/Library/Application Support/skey"

  caveats <<~EOS
    skey needs Accessibility access: System Settings → Privacy & Security → Accessibility.
    After an upgrade, remove skey from that list and add it again (ad-hoc signed builds
    look like a new app to macOS).
  EOS
end
