cask "alt-tab@6.73.0" do
  version "6.73.0"
  sha256 "97f36ecabe6360147a2ed49c80cd8b3f49aad4d10c91135519664386266401af"

  # `self.` is required: Homebrew 7 evaluates casks inside a scope with a local
  # `cask` variable (still nil here), which a bare `cask` would resolve to.
  url "file://#{self.cask.tap.path}/assets/#{token}/AltTab-#{version}.zip"
  name "AltTab"
  desc "Enable Windows-like alt-tab"
  homepage "https://alt-tab-macos.netlify.app/"

  app "AltTab.app"

  uninstall quit: "com.lwouis.alt-tab-macos"

  zap trash: [
    "~/Library/Application Support/com.lwouis.alt-tab-macos",
    "~/Library/Caches/com.lwouis.alt-tab-macos",
    "~/Library/Cookies/com.lwouis.alt-tab-macos.binarycookies",
    "~/Library/HTTPStorages/com.lwouis.alt-tab-macos",
    "~/Library/LaunchAgents/com.lwouis.alt-tab-macos.plist",
    "~/Library/Preferences/com.lwouis.alt-tab-macos.plist",
  ]
end
