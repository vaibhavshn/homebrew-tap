# Written by Keymonk's release workflow.
cask "keymonk" do
  token = ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")
  headers = ["Accept: application/octet-stream"]
  headers << "Authorization: Bearer #{token}" unless token.empty?

  version "0.9.0"
  sha256 "3ab2c0c0df3a5a356b9bfd66bbbb7c1f7230a7c76cb4983398d3070d41dbfc97"

  url "https://api.github.com/repos/vaibhavshn/keymonk/releases/assets/952775890",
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
