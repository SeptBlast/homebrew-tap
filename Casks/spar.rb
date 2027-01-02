cask "spar" do
  version "0.1.0"
  sha256 "70959e294a88a77acd139b349aa16cf157e0b804ffd9bf6c570e272cf3271852"

  url "https://github.com/SeptBlast/spar/releases/download/v#{version}/Spar-#{version}-universal.dmg"
  name "Spar"
  desc "Kubernetes IDE"
  homepage "https://github.com/SeptBlast/spar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Spar.app"

  zap trash: [
    "~/.spar",
    "~/Library/Caches/dev.spar.Spar",
    "~/Library/Preferences/dev.spar.Spar.plist",
    "~/Library/Saved Application State/dev.spar.Spar.savedState",
    "~/Library/WebKit/dev.spar.Spar",
  ]
end
