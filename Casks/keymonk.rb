# Written by Keymonk's release workflow.
cask "keymonk" do
  token = ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")
  headers = ["Accept: application/octet-stream"]
  headers << "Authorization: Bearer #{token}" unless token.empty?

  version "0.5.0"
  sha256 "167ddd7bdd036477daf2b692d5ec8dabfa4d1c2e8eff2318148969bfc94dbb0c"

  url "https://api.github.com/repos/vaibhavshn/keymonk/releases/assets/951878936",
      header: headers
  name "Keymonk"
  desc "Keyboard shortcuts for opening apps and doing things"
  homepage "https://github.com/vaibhavshn/keymonk"

  auto_updates true
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Keymonk.app"

  uninstall quit: "app.keymonk.Keymonk"

  zap trash: [
    "~/.config/keymonk",
    "~/Library/Application Support/Keymonk",
  ]
end
