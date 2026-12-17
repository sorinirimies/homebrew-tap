# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class Cleansys < Formula
  desc "Terminal UI and CLI system cleaner"
  homepage "https://github.com/sorinirimies/cleansys"
  version "0.27.6"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.6/cleansys-aarch64-apple-darwin.tar.gz"
      sha256 "d73a9c11c0320adc34c7e55ad3df999459992460e380a23c86afb3c70be72111"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.6/cleansys-x86_64-apple-darwin.tar.gz"
      sha256 "fe2713b87d8c9befd2cbd508310281ad914f89c7451d6cc91767037a88788a74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.6/cleansys-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e94bc44790c1aed73c773329787570c5a04934f87281aa683723a96c9e498f59"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.6/cleansys-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a6102ee271c808f25e48d40e364b7c772066e445063db6a1f639395a5a82c3f"
    end
  end

  def install
    bin.install "cleansys"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cleansys --version")
  end
end
