# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
cask "cleansys" do
  version "0.27.6"
  sha256 "a9e80caf9fc61d2bb347a2a267067276d8c272d6872de86c6bd076ea6cff6c0a"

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
