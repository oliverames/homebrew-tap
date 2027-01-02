cask "imcp-plus" do
  version "2.0.0-beta.14"
  sha256 "ccd861938c4da3efea7b84e9303fd2ac6f23c99f82592597379bdb3dc42a2fa8"

  url "https://github.com/oliverames/iMCP-plus/releases/download/#{version}/iMCP.zip"
  name "iMCP+"
  desc "Connects AI apps to Notes, Reminders, Mail, Messages and more"
  homepage "https://github.com/oliverames/iMCP-plus"

  livecheck do
    url "https://github.com/oliverames/iMCP-plus/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "mattt/tap/imcp"
  depends_on macos: :sequoia

  app "iMCP.app"

  uninstall launchctl: "com.amesconsulting.imcp.mac.home-helper",
            quit:      [
              "com.amesconsulting.imcp.mac",
              "com.amesconsulting.imcp.mac.helper",
            ]

  zap trash: [
    "~/Library/Application Scripts/com.amesconsulting.imcp.mac",
    "~/Library/Application Support/com.amesconsulting.imcp.mac",
    "~/Library/Application Support/imcp-server",
    "~/Library/Caches/com.amesconsulting.imcp.mac",
    "~/Library/Containers/com.amesconsulting.imcp.mac",
    "~/Library/HTTPStorages/com.amesconsulting.imcp.mac",
    "~/Library/HTTPStorages/com.amesconsulting.imcp.mac.binarycookies",
    "~/Library/Preferences/com.amesconsulting.imcp.mac.helper.plist",
    "~/Library/Preferences/com.amesconsulting.imcp.mac.plist",
    "~/Library/Saved Application State/com.amesconsulting.imcp.mac.helper~iosmac.savedState",
  ]
end
