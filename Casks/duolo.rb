cask "duolo" do
  version "0.2.48"
  sha256 "4f29da07fe564efc6769723d5bbbd2cc1ee4ab16585d37299385aa4bf1cd5deb"

  url "https://github.com/OtterMind/duolo/releases/download/v#{version}/Duolo_#{version}_universal.dmg"
  name "Duolo"
  desc "Run coding agents side by side, each in its own git worktree"
  homepage "https://duolo.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself between brew upgrades.
  auto_updates true
  depends_on macos: :monterey

  app "Duolo.app"
  # The app acts as the command line when run as `duolo`.
  binary "#{appdir}/Duolo.app/Contents/MacOS/Duolo", target: "duolo"

  # Only with `brew uninstall --zap`: also removes tasks, settings and accounts.
  zap trash: [
    "~/.duolo",
    "~/Library/Application Support/io.duolo.desktop",
    "~/Library/Caches/io.duolo.desktop",
    "~/Library/Saved Application State/io.duolo.desktop.savedState",
    "~/Library/WebKit/io.duolo.desktop",
  ]
end
