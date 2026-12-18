cask "tophog" do
  version "0.4.1"
  sha256 "1a3504da099daf36d3573724545904de5800a3d6bbf64bd4b8c4c56a3dfc5500"

  url "https://github.com/lcc40/tophog/releases/download/v#{version}/TopHog.dmg"
  name "TopHog"
  desc "Menu bar monitor for the apps using the most CPU and memory"
  homepage "https://tophog.spree.co.kr/"

  livecheck do
    url "https://tophog.spree.co.kr/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "TopHog.app"

  uninstall quit: "kr.co.spree.TopHog"

  zap trash: [
    "~/Library/Caches/kr.co.spree.TopHog",
    "~/Library/HTTPStorages/kr.co.spree.TopHog",
    "~/Library/Preferences/kr.co.spree.TopHog.plist",
    "~/Library/WebKit/kr.co.spree.TopHog",
  ]
end
