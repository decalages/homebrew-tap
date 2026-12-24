cask "copydb" do
  version "0.4.0"
  sha256 "64ee0c55d81ff1889bc5aa7014ce961dcc30718b5216c4f5ad6999e7a51f7e7d"

  url "https://github.com/decalages/copydb/releases/download/v#{version}/copydb-#{version}-macos-universal.dmg",
      verified: "github.com/decalages/copydb/"
  name "Copydb"
  desc "Copies MySQL tables from one database to another"
  homepage "https://decalages.github.io/copydb/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Copydb.app"
  # A wrapper, as a link would hide from the program that it is part of an app.
  command_wrapper "copydb", executable: "#{appdir}/Copydb.app/Contents/MacOS/copydb"

  uninstall quit: "io.github.decalages.copydb"

  zap launchctl: "io.github.decalages.copydb",
      trash:     [
        "~/Library/Application Support/copydb",
        "~/Library/LaunchAgents/io.github.decalages.copydb.plist",
        "~/Library/Saved Application State/io.github.decalages.copydb.savedState",
      ]

  caveats <<~EOS
    Copydb is not signed by a registered Apple developer, so macOS blocks its
    first launch. To allow it, choose "Open Anyway" in System Settings >
    Privacy & Security, or run:

      xattr -dr com.apple.quarantine #{appdir}/Copydb.app
  EOS
end
