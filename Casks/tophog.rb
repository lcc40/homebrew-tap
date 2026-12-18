cask "tophog" do
  version "0.4.0"
  sha256 "00c3bcbbcbae5c4460b7b1a258826040b25a417bc9d4acb6ef2b53387dd662e9"

  url "https://github.com/lcc40/tophog/releases/download/v#{version}/TopHog.dmg",
      verified: "github.com/lcc40/tophog/"
  name "TopHog"
  desc "Menu bar monitor for the apps using the most CPU and memory"
  homepage "https://tophog.spree.co.kr/"

  livecheck do
    url "https://tophog.spree.co.kr/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "TopHog.app"

  uninstall quit: "kr.co.spree.TopHog"

  zap trash: [
    "~/Library/Caches/kr.co.spree.TopHog",
    "~/Library/HTTPStorages/kr.co.spree.TopHog",
    "~/Library/Preferences/kr.co.spree.TopHog.plist",
    "~/Library/WebKit/kr.co.spree.TopHog",
  ]
end
