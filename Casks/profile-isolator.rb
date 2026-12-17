cask "profile-isolator" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.1.0"
  sha256 arm:   "275913d373687f557a3ecc9414fe836632d285fdbbf93163074f30e71b2b38f7",
         intel: "cf76db3c5f46234253dd1305856351b5d832e35ef266497e6c0e9bac39a835df"

  url "https://github.com/lottshin/profile-isolator/releases/download/v#{version}/ProfileIsolator-macos-#{arch}.dmg"
  name "Profile Isolator"
  desc "Isolated config and credential profiles for AI coding CLIs"
  homepage "https://github.com/lottshin/profile-isolator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Profile Isolator.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Profile Isolator.app"]
  end

  uninstall quit: "com.newgod.aicliprofileisolator"

  zap trash: [
    "~/Library/Application Support/com.newgod.aicliprofileisolator",
    "~/Library/Caches/com.newgod.aicliprofileisolator",
    "~/Library/HTTPStorages/com.newgod.aicliprofileisolator",
    "~/Library/Preferences/com.newgod.aicliprofileisolator.plist",
    "~/Library/Saved Application State/com.newgod.aicliprofileisolator.savedState",
    "~/Library/WebKit/com.newgod.aicliprofileisolator",
  ]

  caveats <<~EOS
    Profile Isolator is not yet Apple-notarized. After Homebrew verifies the
    SHA-256 checksum above, this cask clears the macOS quarantine attribute on
    #{appdir}/Profile Isolator.app so it can launch directly.
  EOS
end
