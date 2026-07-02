cask "displaytoggle" do
  version "1.0"
  sha256 "d28ef72804721e2b68dc93e32c453641f2a0e2d3cfc6cc89a3ac7bb21e42443a"

  url "https://github.com/nullne/toggle-display/releases/download/v#{version}/DisplayToggle-#{version}.dmg"
  name "DisplayToggle"
  desc "Menu-bar app to toggle displays, caffeine mode, and break reminders"
  homepage "https://github.com/nullne/toggle-display"

  # 应用为 ad-hoc 签名（未公证）。安装后首次右键 → 打开，或执行
  # `xattr -dr com.apple.quarantine /Applications/DisplayToggle.app`。
  app "DisplayToggle.app"

  zap trash: [
    "~/Library/Preferences/com.displaytoggle.app.plist",
  ]
end
