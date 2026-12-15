# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
cask "cleansys" do
  version "0.27.2"
  sha256 "2bc6c573c3f8f0fda6f3492d023832ab3a4f8f7c276233fced7ddcc1ca259e92"

  url "https://github.com/sorinirimies/cleansys/releases/download/v#{version}/cleansys-#{version}-macos.dmg"
  name "CleanSys"
  desc "Modern system cleaner for Linux, macOS and Windows"
  homepage "https://github.com/sorinirimies/cleansys"

  depends_on :macos

  app "CleanSys.app"

  zap trash: "~/Library/Application Support/cleansys"

  caveats <<~EOS
    CleanSys is not notarized by Apple. If macOS says it cannot be opened, run:
      xattr -dr com.apple.quarantine "#{appdir}/CleanSys.app"
  EOS
end
