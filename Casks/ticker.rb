cask "ticker" do
  version "1.0.11.2"
  sha256 "35bda64b1db4daf78b3e6419ec374040ade0ee82297e606298e34dbcaad40b74"

  url "https://updates.tickertimer.app/downloads/stable/Ticker-#{version}.dmg"
  name "Ticker"
  desc "Ticker keeps time tracking where you work: in your Mac menu bar. Start, switch, and log time without opening Jira or Tempo in your browser, so tracking fits naturally into your day."
  homepage "https://www.tickertimer.app/"

  livecheck do
    url "https://updates.tickertimer.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Ticker.app"

  zap trash: [
    "~/Library/Caches/app.tickertimer.Ticker",
    "~/Library/Containers/app.tickertimer.Ticker",
  ]
end
