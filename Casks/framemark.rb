cask "framemark" do
  version "1.0"
  sha256 "0701eda4af4a5a33f406f2857a0557340ba49718357a2a4bba833e01a412d7b8"

  url "https://github.com/ericbrophy/homebrew-framemark/releases/download/v#{version}/framemark-#{version}.zip"
  name "Framemark"
  desc "Screenshot and annotation app that never uses the network"
  homepage "https://github.com/ericbrophy/homebrew-framemark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Framemark.app"

  uninstall quit: "com.ericbrophy.framemark"

  zap trash: "~/Library/Containers/com.ericbrophy.framemark"

  caveats <<~EOS
    Framemark runs from the menu bar. On first launch, allow Screen Recording in
    System Settings > Privacy & Security, and choose where to save screenshots.
  EOS
end
