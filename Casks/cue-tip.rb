cask "cue-tip" do
  version "0.1.0,2"
  sha256 "a00dd87ae6f75f396e8449fac662737d6d16a5fb4a2624ae35fa59fe71333f35"

  url "https://github.com/tal/cue-tip/releases/download/v#{version.csv.first}-build.#{version.csv.second}/cue-tip-macOS-universal.zip"
  name "cue-tip"
  desc "Reads coding agent replies, selections and clipboard text aloud"
  homepage "https://cuetip.dev/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-build\.(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "cue-tip.app"

  uninstall quit: "by.tal.cue-tip"

  zap trash: [
    "~/Library/Application Support/by.tal.cue-tip",
    "~/Library/Application Support/CueTip",
    "~/Library/Caches/by.tal.cue-tip",
    "~/Library/Caches/CueTipSpeechService",
    "~/Library/HTTPStorages/by.tal.cue-tip",
    "~/Library/HTTPStorages/CueTipSpeechService",
    "~/Library/Preferences/by.tal.cue-tip.plist",
  ]
end
