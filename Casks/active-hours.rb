cask "active-hours" do
  version "0.1.4"
  sha256 "d71270aa1c096556d703dfe0e0ab4fdbbebfa77ff28260e8d27bf432ed5cbbd0"

  url "https://github.com/hamzak106-dev/homebrew-tap/releases/download/active-hours-#{version}/ActiveHours-#{version}-universal.dmg",
      verified: "github.com/hamzak106-dev/homebrew-tap/"
  name "Active Hours"
  desc "Transparent work activity tracking for teams"
  homepage "https://activehours.bitandbytes.net/"

  livecheck do
    url "https://activehours.bitandbytes.net/downloads/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Active Hours.app"

  zap trash: [
    "~/Library/Application Support/com.bitandbytes.activehours",
    "~/Library/Caches/com.bitandbytes.activehours",
    "~/Library/Logs/com.bitandbytes.activehours",
    "~/Library/Preferences/com.bitandbytes.activehours.plist",
    "~/Library/Saved Application State/com.bitandbytes.activehours.savedState",
    "~/Library/WebKit/com.bitandbytes.activehours",
  ]

  caveats <<~EOS
    Active Hours is not notarized by Apple yet. The first time you open it, macOS blocks it:
    go to System Settings > Privacy & Security and click "Open Anyway".

    Then allow Accessibility, Input Monitoring and Screen Recording for Active Hours in the
    same Privacy & Security settings, and sign in with the invitation code from your admin.
  EOS
end
