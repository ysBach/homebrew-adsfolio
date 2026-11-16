cask "adsfolio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.1"
  sha256 arm: "258cc7572d561af266a6fc875df4898f61f5fbd0a7ee5e769f60e5cc635fcd44",
         intel: "254f6eeb0bf7847a511d9aa90fdd729579482e9324695d7922e0c5d12a4c0db3"

  url "https://github.com/ysBach/adsfolio/releases/download/v#{version}/adsfolio-macos-#{arch}.zip"
  name "ADSfolio"
  desc "Research PDF library with ADS, DOI metadata, and local references"
  homepage "https://github.com/ysBach/adsfolio"

  depends_on macos: :sequoia

  app "ADSfolio.app"
  binary "#{appdir}/ADSfolio.app/Contents/MacOS/adsfolio-cli", target: "adsfolio"

  uninstall quit: "io.github.ysbach.adsfolio"
end
