cask "beastquest" do
  version "1.2.1"
  sha256 "269ade420f5f4b1feb50aa1bccd0ade0ba8b568999818785965e0c22bc1624e8"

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
