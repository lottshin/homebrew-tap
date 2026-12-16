cask "profile-isolator" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.0.1"
  sha256 arm:   "b7545af1616565967b53a8e4688f2ec9f5c88999a9e780f51ff84722e627cf04",
         intel: "b96753e5ee694a72813cdec0e67c790c4878e2f1aaddfc48f6059a30b65ea803"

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
