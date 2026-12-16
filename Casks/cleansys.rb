# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
cask "cleansys" do
  version "0.27.4"
  sha256 "5229273f435ed4d94bc58e95c61ab288f51147e94b59ebc43c6cc31e2ae0593a"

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
