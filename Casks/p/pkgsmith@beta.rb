cask "pkgsmith@beta" do
  version "1.1.0-beta.8"
  sha256 "dc91aa1a7cfe7e5d52692bec89b8847ed75144aaf8adfd74f1012ca97d5589a2"

  url "https://github.com/Fogh/pkg-updates/releases/download/#{version}/PKGSmith-#{version}-macos.zip"
  name "PKGSmith Beta"
  desc "Create signed PKG and DMG installers from reusable project definitions"
  homepage "https://pkgsmith.app/"

  livecheck do
    skip "Updated by PKGSmith beta release automation"
  end

  conflicts_with cask: "pkgsmith"
  depends_on macos: :tahoe

  app "PKGSmith.app"
  binary "PKGSmith.app/Contents/MacOS/PKGSmith", target: "pkgsmith"

  zap trash: [
    "~/Library/Application Support/PKGSmith",
    "~/Library/Caches/dk.foghdev.PKGSmith",
    "~/Library/Preferences/dk.foghdev.PKGSmith.plist",
    "~/Library/Saved Application State/dk.foghdev.PKGSmith.savedState",
  ]
end
