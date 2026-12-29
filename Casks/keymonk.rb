# Written by Keymonk's release workflow.
cask "keymonk" do
  version "0.11.0"
  sha256 "fc45802f7458b1dfdf4a1014a4f206e5afc999510ab5c037fe151ae3eb5e0e68"

  url "https://github.com/vaibhavshn/keymonk/releases/download/v#{version}/Keymonk-#{version}-arm64.zip"
  name "Keymonk"
  desc "Keyboard shortcuts for opening apps and doing things"
  homepage "https://github.com/vaibhavshn/keymonk"

  auto_updates true
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Keymonk.app"

  # Keymonk isn't notarized, so macOS would warn about the download the first time it opens.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Keymonk.app"], must_succeed: false
  end

  uninstall quit: "app.keymonk.Keymonk"

  zap trash: [
    "~/.config/keymonk",
    "~/Library/Application Support/Keymonk",
    "~/Library/Caches/app.keymonk.Keymonk.running",
    "~/Library/Caches/app.keymonk.Keymonk.update",
  ]
end
