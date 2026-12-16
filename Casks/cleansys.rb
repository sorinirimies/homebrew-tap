# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
cask "cleansys" do
  version "0.27.5"
  sha256 "ac3775ef4fc6692551cffd1c79e02c451093508ddcc4013d316363d85f3e8a0d"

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
