cask "minitart-app" do
  version "0.1.3"
  sha256 "bd9b8243693cf7e27c6d05e1a581808f847ba58af9d0f317aff53e00e1d02f59"

  url "https://github.com/zurfyx/minitart/releases/download/app-v#{version}/minitart-app-#{version}.zip"
  name "minitart"
  desc "Menu bar companion for minitart, GitHub Actions runners in Tart VMs"
  homepage "https://minitart.dev/"

  depends_on arch: :arm64
  # One install sets up both: the app watches the minitart on this Mac.
  depends_on formula: "zurfyx/tap/minitart"
  depends_on macos: :sonoma

  app "minitart.app"

  uninstall quit: "sh.rovira.minitart.app"

  zap trash: "~/Library/Preferences/sh.rovira.minitart.app.plist"
end
