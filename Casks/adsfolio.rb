cask "adsfolio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm: "2523315a1710d599f952f30a899ab49d192dc7af99774dd77ccd514e3e46278a",
         intel: "549dc041e6213d3831737ba25dccfbf4cda0b8effbae68ffcf79ce767d8f257c"

  url "https://github.com/ysBach/adsfolio/releases/download/v#{version}/adsfolio-macos-#{arch}.zip"
  name "ADSfolio"
  desc "Research PDF library with ADS, DOI metadata, and local references"
  homepage "https://github.com/ysBach/adsfolio"

  depends_on macos: :sequoia

  app "ADSfolio.app"
  binary "#{appdir}/ADSfolio.app/Contents/MacOS/adsfolio-cli", target: "adsfolio"

  uninstall quit: "io.github.ysbach.adsfolio"
end
