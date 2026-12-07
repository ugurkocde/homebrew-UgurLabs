# Updated by the Release workflow of ugurkocde/TenuVault on every stable release.
cask "tenuvault" do
  arch arm: "arm64", intel: "x64"

  version "0.6.4"
  sha256 arm:   "b5b0d3ce829bf1edde6ead2875486f5e57d433e849e9c7c601f81caa47c6cbab",
         intel: "85dae428a6a53400eb6ad8be4c500af03d4ad6f6e6bd929fe1de8316104620bb"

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
