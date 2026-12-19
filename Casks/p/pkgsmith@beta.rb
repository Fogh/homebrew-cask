cask "pkgsmith@beta" do
  version "1.1.0-beta.9"
  sha256 "f1e6fd09cb113939fd124f51c5dacd9171d751607573a01ffc0d9890c9d9121e"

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
