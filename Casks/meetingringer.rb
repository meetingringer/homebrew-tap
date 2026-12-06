cask "meetingringer" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.30"
  sha256 arm:   "fa86da11142e2b34813610ea027aaeb9330c5253e70667947dd0ddd057d0d432",
         intel: "a543a6b75e08866cc84f1def88a1508e52860d53bc10fe479b2a15568e90ee6d"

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
