cask "profile-isolator" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.2.0"
  sha256 arm:   "a858fca68c1a8864027b85041554d12c5aca19525c9e2592722e571fe938ae7a",
         intel: "5e38959008635d7d0e310c6cf1085bffb49c8a29de76a5e0665f1eda7d680e96"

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
  binary "#{appdir}/Profile Isolator.app/Contents/MacOS/pi"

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
