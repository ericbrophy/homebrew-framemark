cask "framemark" do
  version "1.2"
  sha256 "cd1f1563899c9623515ac41755822e836a8aecce25422a0413e9437b33d9944d"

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
