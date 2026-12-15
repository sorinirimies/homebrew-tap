# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
cask "tokenburn" do
  version "0.4.7"
  sha256 "90a5cd6bf757f5a5aea2538c7af7ae69b537275a0760ccd240f3fff888d08d02"

  url "https://github.com/sorinirimies/tokenburn/releases/download/v#{version}/tokenburn-#{version}-macos.dmg"
  name "TokenBurn"
  desc "AI coding agent token and cost usage, from local logs"
  homepage "https://github.com/sorinirimies/tokenburn"

  depends_on :macos

  app "TokenBurn.app"

  zap trash: "~/Library/Application Support/tokenburn"

  caveats <<~EOS
    TokenBurn is not notarized by Apple. If macOS says it cannot be opened, run:
      xattr -dr com.apple.quarantine "#{appdir}/TokenBurn.app"
  EOS
end
