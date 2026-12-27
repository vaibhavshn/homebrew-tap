# Written by Keymonk's release workflow.
cask "keymonk" do
  token = ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")
  headers = ["Accept: application/octet-stream"]
  headers << "Authorization: Bearer #{token}" unless token.empty?

  version "0.8.0"
  sha256 "526c02081d0a99a6e9ffd6edc9b8fb9450a32331866ae68b3efde7424cfd3d3b"

  url "https://api.github.com/repos/vaibhavshn/keymonk/releases/assets/952648708",
      header: headers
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
  ]
end
