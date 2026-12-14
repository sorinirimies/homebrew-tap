# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
cask "flashkraft" do
  version "3.0.4"
  sha256 "8efb561e31bace0c90f749acb3b2d0d0f509f5d435f88a2295de3477f520788f"

  url "https://github.com/sorinirimies/flashkraft/releases/download/v#{version}/flashkraft-#{version}-macos.dmg"
  name "FlashKraft"
  desc "Write an OS image to one USB stick or ten at once"
  homepage "https://github.com/sorinirimies/flashkraft"

  depends_on :macos

  app "FlashKraft.app"

  zap trash: "~/Library/Application Support/flashkraft"

  caveats <<~EOS
    FlashKraft is not notarized by Apple. If macOS says it cannot be opened, run:
      xattr -dr com.apple.quarantine "#{appdir}/FlashKraft.app"
  EOS
end
