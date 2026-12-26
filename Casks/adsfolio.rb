cask "adsfolio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.1"
  sha256 arm: "5a22f4f913a0c7f33f74123a268ab93dc5121a4b5e4a303bf4ad18f06c822d48",
         intel: "a8f786c9445349907bc363a89046dcc6a60654a0a859962b5e86959f19544181"

  url "https://github.com/ysBach/adsfolio/releases/download/v#{version}/adsfolio-macos-#{arch}.zip"
  name "ADSfolio"
  desc "Research PDF library with ADS, DOI metadata, and local references"
  homepage "https://github.com/ysBach/adsfolio"

  depends_on macos: :sequoia

  app "ADSfolio.app"
  binary "#{appdir}/ADSfolio.app/Contents/MacOS/adsfolio-cli", target: "adsfolio"

  uninstall quit: "io.github.ysbach.adsfolio"
end
