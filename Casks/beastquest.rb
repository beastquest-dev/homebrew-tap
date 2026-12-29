cask "beastquest" do
  version "1.1.1"
  sha256 "9f58834de077ba7107c7aab8217d3822cb72a2da7d3b1acb5b9119dc0a34973d"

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
