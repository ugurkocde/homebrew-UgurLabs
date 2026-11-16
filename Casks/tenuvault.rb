# Updated by the Release workflow of ugurkocde/TenuVault on every stable release.
cask "tenuvault" do
  arch arm: "arm64", intel: "x64"

  version "0.5.3"
  sha256 arm:   "fb753eb087aac9475bfd2f92ec8b1d2f9da7ff09393633ec16e93e7fa263add8",
         intel: "90bafe9d042f3f1d69943f0c7b3cfbde7ea1c9db135e595da5d1bc7c72464b51"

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
