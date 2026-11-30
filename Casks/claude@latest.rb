cask "claude@latest" do
  version "8.19396.0,026caabf57546a423d21d4d2e9613c3fbdc5d69d"
  sha256 "073a654338becd6e19fd1414a08c14a42f31912e7ebc0a61374fc5c983f40d6c"

  url "https://downloads.claude.ai/releases-latest/darwin/universal/#{version.csv.first}/Claude-#{version.csv.second}.zip"
  name "Claude"
  desc "Anthropic's Claude desktop app, Latest release channel"
  homepage "https://claude.com/download"

  livecheck do
    url "https://downloads.claude.ai/releases-latest/darwin/universal/RELEASES.json"
    regex(%r{/(\d+(?:\.\d+)+)/Claude[._-](\h+)\.zip}i)
    strategy :json do |json, regex|
      json["releases"]&.map do |release|
        match = release.dig("updateTo", "url")&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  auto_updates true
  conflicts_with cask: "claude"
  depends_on macos: :ventura

  app "Claude.app"

  uninstall quit: [
    "com.anthropic.claudefordesktop",
    "com.anthropic.claudefordesktop.helper",
  ]

  zap trash: [
    "~/Library/Application Support/Claude",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.anthropic.claudefordesktop.sfl*",
    "~/Library/Caches/com.anthropic.claudefordesktop",
    "~/Library/Caches/com.anthropic.claudefordesktop.ShipIt",
    "~/Library/HTTPStorages/com.anthropic.claudefordesktop",
    "~/Library/Logs/Claude",
    "~/Library/Preferences/com.anthropic.claudefordesktop.plist",
    "~/Library/Saved Application State/com.anthropic.claudefordesktop.savedState",
  ]
end
