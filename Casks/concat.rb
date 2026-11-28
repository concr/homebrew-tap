cask "concat" do
  version "0.2.13"
  sha256 "0d978c8aa408921a009b8e1cb3f96387596806d64428e3e623ae8342b5e2b6f8"

  url "https://github.com/jub0t/Concat/releases/download/v#{version}/Concat-#{version}-macos-arm64.dmg"
  name "Concat"
  desc "Truly free, open-source, local-first, cross-platform CapCut replacement"
  homepage "https://github.com/jub0t/Concat"

  livecheck do
    url :url
    strategy :github_latest
  end

  # auto_updates true

  depends_on arch: [:arm64]
  # depends_on macos: :ventura # runs from 12.0 monterey but 13.0 ventura is the lowest we can use

  # conflicts_with cask: ""

  depends_on macos: :monterey

  app "Concat.app"

  bundle_id = "com.concat.editor"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Concat.app"]
    run "/bin/echo", args: ["🦠  Removed quarantine from {{token}}."], print_stdout: true
  end

  zap trash: [
    "~/Library/Application Support/#{bundle_id}",
    "~/Library/Caches/#{bundle_id}",
    "~/Library/HTTPStorages/#{bundle_id}",
    "~/Library/Preferences/#{bundle_id}.plist",
    "~/Library/Saved Application State/#{bundle_id}.savedState",
  ]

  # caveats <<~EOS
  #   #{token} is not notarized by Apple. On first launch macOS will block it:
  #   open it once, then go to System Settings → Privacy & Security and click
  #   "Open Anyway". This is only needed once.
  #
  #   Run the commmand m5uploader from terminal and then notarize it in settings.
  # EOS

  # caveats do
  #   unsigned_accessibility
  # end
end
