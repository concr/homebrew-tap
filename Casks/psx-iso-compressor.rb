cask "psx-iso-compressor" do
  version "1.4.3"
  sha256 "daabf7d71656e5bfbc795b962c1c8f28ca0d55c17c230d7d75861f899ad5dac5"

  url "https://github.com/wako69420/iso-compressor/releases/download/v#{version}/ISO_Compressor_Mac.zip"
  name "PS1, PS2 & PSP ISO Compressor"
  desc "A simple, drag-and-drop utility that compresses massive PS1, PS2, and PSP .ISO and .CUE"
  homepage "https://github.com/wako69420/iso-compressor/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # auto_updates true

  depends_on arch: [:arm64, :intel]
  depends_on macos: :monterey
  # conflicts_with cask: ""

  app "ISO Compressor (Mac).app", target: "PSX ISO Compressor.app"
  # bundle_id = ""

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/PSX ISO Compressor.app"]
    run "/bin/echo", args: ["🦠  Removed quarantine from {{token}}."], print_stdout: true
  end
end
