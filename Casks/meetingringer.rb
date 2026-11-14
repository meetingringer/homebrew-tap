cask "meetingringer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.29"
  sha256 arm:   "4431d2832d7da4cd7d62fe9752cbe51b0891e301b2932e227cbd5a5689e77a8f",
         intel: "6c5ec3090a75df1a4e91a08a6e8da790f8d5983e0a77859d9fc9b25d4d8fc7e2"

  url "https://github.com/meetingringer/meetingringer/releases/download/v#{version}/Meeting.Ringer_#{version}_#{arch}.dmg",
      verified: "github.com/meetingringer/meetingringer/"
  name "Meeting Ringer"
  desc "Incoming-call style alarms for calendar meetings"
  homepage "https://meetingringer.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "Meeting Ringer.app"

  zap trash: [
    "~/Library/Application Support/com.meetingringer",
    "~/Library/Caches/com.meetingringer",
    "~/Library/Logs/com.meetingringer",
    "~/Library/Preferences/com.meetingringer.plist",
    "~/Library/Saved Application State/com.meetingringer.savedState",
  ]
end
