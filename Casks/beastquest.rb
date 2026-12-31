cask "beastquest" do
  version "1.2.2"
  sha256 "35fede977cd7d0b91462465e57da2d4a864042059bc56597488c64fa49d86293"

  url "https://github.com/beastquest-dev/BeastQuest/releases/download/v#{version}/BeastQuest-#{version}-arm64.dmg"
  name "BeastQuest"
  desc "Bot client for AdventureQuest Worlds"
  homepage "https://github.com/beastquest-dev/BeastQuest"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "BeastQuest.app"

  caveats <<~EOS
    Artix's rules don't allow botting, so there is some risk to your
    account. Use it at your own discretion.

    BeastQuest is not signed with an Apple developer certificate, so
    macOS blocks it the first time. Open it once, then go to
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
