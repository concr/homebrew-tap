cask "atomic-chat" do
  version "2.7.3"
  sha256 "92197947c2152a326a0a447de145774234c52ea5db8807042a232664c7f6ec20"

  url "https://github.com/AtomicBot-ai/Atomic-Chat/releases/download/v#{version}/Atomic.Chat_#{version}_universal.dmg"
  name "Atomic Chat"
  desc "Local AI app and inference engine for agents"
  homepage "https://atomic.chat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # auto_updates true

  depends_on arch: [:arm64, :intel]
  depends_on macos: :ventura

  # conflicts_with cask: ""

  app "Atomic Chat.app"

  bundle_id = "chat.atomic.app"

  zap trash: [
    "~/Library/Application Support/#{bundle_id}",
    "~/Library/Caches/#{bundle_id}",
    "~/Library/HTTPStorages/#{bundle_id}",
    "~/Library/Preferences/#{bundle_id}.plist",
    "~/Library/Saved Application State/#{bundle_id}.savedState",
    "~/Library/WebKit/#{bundle_id}",
  ]
end
