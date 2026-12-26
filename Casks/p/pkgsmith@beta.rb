cask "pkgsmith@beta" do
  version "1.1.1-beta.1"
  sha256 "c4933902ede78a347b8e623a56ec91071cd526a34a6e6c5991c6bcf1a071f45a"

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
