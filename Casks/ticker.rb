cask "ticker" do
  version "1.0.11.1"
  sha256 "9573a98d26dc38eaef718f6be923bb9390d072ea0b4edd8551e3b84ccddb3952"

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
