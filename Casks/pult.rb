cask "pult" do
  version "1.1.2"
  sha256 "f74caed735f5d2ffc4603f88bc2fa988e9f7360c57577f3138c155cdbfb56e59"

  url "https://getpult.app/download/Pult-#{version}.dmg"
  name "Pult"
  desc "Serial console broker for humans and AI agents"
  homepage "https://getpult.app/"

  livecheck do
    url "https://getpult.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Pult.app"
  binary "#{appdir}/Pult.app/Contents/Helpers/pult"

  # The daemon runs from the app bundle; Pult registers it again the next time it opens,
  # so an upgrade (brew reopens the app) keeps it and the login item.
  uninstall launchctl: "dev.pult.app.daemon",
            quit:      "dev.pult.app"

  zap trash: [
    "~/.config/pult",
    "~/Library/Application Support/Pult",
    "~/Library/Caches/dev.pult.app",
    "~/Library/HTTPStorages/dev.pult.app",
    "~/Library/Logs/Pult",
    "~/Library/Preferences/dev.pult.app.plist",
  ]
end
