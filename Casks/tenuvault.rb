# Updated by the Release workflow of ugurkocde/TenuVault on every stable release.
cask "tenuvault" do
  arch arm: "arm64", intel: "x64"

  version "0.6.3"
  sha256 arm:   "bfed45e835e9f703c0cac087a80b706617b5caa2b627f08b7fb5c5f6557ddd0a",
         intel: "4c78f9845fd0a2b99b3557b27a4eb07c76c8cff1b4b69602cce68e3d3d30f21d"

  url "https://github.com/ugurkocde/TenuVault/releases/download/v#{version}/TenuVault-#{version}-mac-#{arch}.dmg",
      verified: "github.com/ugurkocde/TenuVault/"
  name "TenuVault"
  desc "Back up and restore Microsoft Intune configuration"
  homepage "https://www.tenuvault.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "TenuVault.app"
end
