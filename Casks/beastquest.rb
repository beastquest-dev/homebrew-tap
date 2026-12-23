cask "beastquest" do
  version "1.0.0"
  sha256 "1e33c8f0f526e4cb8e4aac36bacb96ab54552b8a519b6c9b74e53c1d6edcedfc"

  url "https://github.com/beastquest-dev/BeastQuest/releases/download/v#{version}/BeastQuest-#{version}-arm64.dmg"
  name "BeastQuest"
  desc "Bot client for AdventureQuest Worlds"
  homepage "https://github.com/beastquest-dev/BeastQuest"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "BeastQuest.app"

  caveats <<~EOS
    Artix Entertainment bans botting. Using BeastQuest can get your
    account suspended or permanently banned.

    BeastQuest is not signed with an Apple developer certificate, so
    macOS blocks it the first time. Open it once, then go to
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
