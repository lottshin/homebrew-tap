cask "profile-isolator" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.0.2"
  sha256 arm:   "38de0b0deb28a105bd6f8716945b9b8945ebde777905bd3197dfac9fd158b91a",
         intel: "3cc8b80021b0add98be89cf8e3dc1ff838258f04bb016abd6ce5ba4ec1878f7f"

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
