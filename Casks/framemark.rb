cask "framemark" do
  version "1.3"
  sha256 "fa34bffdd4b0e08ba42479a3503cd7c3cba0dad6dc686e85de5909f04298599f"

  url "https://github.com/ericbrophy/homebrew-framemark/releases/download/v#{version}/framemark-#{version}.zip"
  name "Framemark"
  desc "Screenshot and annotation app that keeps screenshots under your control"
  homepage "https://github.com/ericbrophy/homebrew-framemark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Framemark.app"

  uninstall quit: "com.ericbrophy.framemark"

  zap trash: [
    "~/Library/Containers/com.ericbrophy.framemark",
    "~/Library/Containers/com.ericbrophy.framemark.UpdateChecker",
  ]

  caveats <<~EOS
    Framemark runs from the menu bar. On first launch, allow Screen Recording in
    System Settings > Privacy & Security, and choose where to save screenshots.
  EOS
end
