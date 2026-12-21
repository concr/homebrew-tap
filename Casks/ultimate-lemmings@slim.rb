cask "ultimate-lemmings@slim" do
  version "3.4,build128"
  sha256 "a2d8e19b870a1bacc38ed602d2bae7bfb7020a2bd5e92c5d77c061deb1193fd8"

  url "https://github.com/ErikVeland/Lemmings/releases/download/v#{version.csv.first}/UltimateLemmings-#{version.csv.first}-#{version.csv.second}-slim.zip"
  name "Ultimate Lemmings (slim)"
  desc "Unofficial native port of the 2D Lemmings games - no soundtracks included"
  homepage "https://www.reddit.com/r/macgaming/comments/1x0myc9/ultimate_lemmings_all_2d_lemmings_for_modern_macs/"

  livecheck do
    url :url
    regex(/^UltimateLemmings[._-]v?(\d+(?:\.\d+)+)[._-](build\d+)-slim\.zip$/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  # depends_on macos: :ventura # runs from 12.3 monterey but 13.0 ventura is the lowest we can use

  conflicts_with cask: "ultimate-lemmings"
  # auto_updates true

  depends_on arch: [:arm64, :intel]
  depends_on macos: :monterey

  app "Ultimate Lemmings.app"

  bundle_id = "academy.glasscode.lemmings"

  postflight_steps do
    remove "__MACOSX", recursive: true
  end

  zap trash: [
    "~/Library/Application Support/#{bundle_id}",
    "~/Library/Caches/#{bundle_id}",
    "~/Library/HTTPStorages/#{bundle_id}",
    "~/Library/Preferences/#{bundle_id}.plist",
    "~/Library/Saved Application State/#{bundle_id}.savedState",
  ]
end
