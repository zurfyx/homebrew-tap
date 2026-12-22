cask "minitart-app" do
  version "0.1.4"
  sha256 "b8e24fc43161344dca52ecc135718e9c1363c79318ab41813e089dcd7726ab19"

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
