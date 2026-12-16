# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class CleansysWeb < Formula
  desc "Local web UI for system cleanup"
  homepage "https://github.com/sorinirimies/cleansys"
  version "0.27.5"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.5/cleansys-web-aarch64-apple-darwin.tar.gz"
      sha256 "912b610ff98b24e51b6a3d97818823e7f2e3505bc23706de4ae503c5d74b27d8"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.5/cleansys-web-x86_64-apple-darwin.tar.gz"
      sha256 "e255f8ceb3018c87e694ab2c1eeb155c38ff56a98b6ba440f55474ca3b9735a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.5/cleansys-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7858673369f22fdf5bc5f523307fd3d2997478c2559171712c00d6ff65fedc47"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.5/cleansys-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bf33acf99d53e590f5c640f40e96da190ff408ccf7422ef7df423963db48f08"
    end
  end

  def install
    bin.install "cleansys-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cleansys-web --version")
  end
end
