cask "displaytoggle" do
  version "1.0.1"
  sha256 "fed298763acd75e554cfda1dec88981554ccf58e3908db8ab6317c33dd0da805"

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
