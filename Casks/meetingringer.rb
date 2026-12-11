cask "meetingringer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.31"
  sha256 arm:   "ca5e1c8e34968571f8febfef1af29f1e42293a158cc96078c966a2fa8f0c4565",
         intel: "78cdcdabfe1eeea47fa565ea591f10a347dbbce5b7b8d3ab09dc5da08b13f061"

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
