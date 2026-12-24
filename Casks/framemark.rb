cask "framemark" do
  version "1.1"
  sha256 "4f8f750eb91b69039f7dc36568f397f120e6dbec1c5cfa75531ca8b52742f618"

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
