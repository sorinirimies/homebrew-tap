# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class Cleansys < Formula
  desc "Terminal UI and CLI system cleaner"
  homepage "https://github.com/sorinirimies/cleansys"
  version "0.27.4"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.4/cleansys-aarch64-apple-darwin.tar.gz"
      sha256 "4baf16b1efc361207fb0742fac56de3b91d88aafb4f85665b830877d5e05ab3c"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.4/cleansys-x86_64-apple-darwin.tar.gz"
      sha256 "fb9697769c4f5c92fa0eadd625274563642f870c6d72bc692c570e13612d3d91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.4/cleansys-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8bc2636527c27bf805e44dcbc643fb26ebb6c35d15931ef3cfecc8f2ba14e61"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.4/cleansys-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0694ff2d709abb0e70a542c98e44a03442fedfe3a8d5be157a4d2a08845b5c59"
    end
  end

  def install
    bin.install "cleansys"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cleansys --version")
  end
end
