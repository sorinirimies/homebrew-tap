# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
cask "gitkraft" do
  version "1.6.2"
  sha256 "6a2fd92e765bf2e96f35cd2bba2334adf6a1bf7de360bd30be9ff4e8d0cbf6d1"

  url "https://github.com/sorinirimies/gitkraft/releases/download/v#{version}/gitkraft-#{version}-macos.dmg"
  name "GitKraft"
  desc "Git IDE written entirely in Rust: desktop GUI and terminal UI"
  homepage "https://github.com/sorinirimies/gitkraft"

  depends_on :macos

  app "GitKraft.app"

  zap trash: "~/Library/Application Support/gitkraft"

  caveats <<~EOS
    GitKraft is not notarized by Apple. If macOS says it cannot be opened, run:
      xattr -dr com.apple.quarantine "#{appdir}/GitKraft.app"
  EOS
end
