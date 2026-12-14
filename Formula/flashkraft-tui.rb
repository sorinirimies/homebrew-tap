# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class FlashkraftTui < Formula
  desc "Terminal UI to write OS images to USB drives"
  homepage "https://github.com/sorinirimies/flashkraft"
  version "3.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/flashkraft/releases/download/v3.0.4/flashkraft-tui-aarch64-apple-darwin.tar.gz"
      sha256 "46883cc856f9b9eb9e3197216f9b5519ea2121544e6edee0df54c39c484b2845"
    end
    on_intel do
      url "https://github.com/sorinirimies/flashkraft/releases/download/v3.0.4/flashkraft-tui-x86_64-apple-darwin.tar.gz"
      sha256 "b306dc7bfb009cb51589725fc9759aa7d56c165680ad7a2caf489c21d4d2fe05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/flashkraft/releases/download/v3.0.4/flashkraft-tui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9415dbeb91db09ac0701e34ee0d300f48959d93fea18db8c29d376c3ced963db"
    end
    on_intel do
      url "https://github.com/sorinirimies/flashkraft/releases/download/v3.0.4/flashkraft-tui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6138c770505370cad60a010cbce49e1c607e41b62cb66a5fb3fc26ab99e1a8f"
    end
  end

  def install
    bin.install "flashkraft-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flashkraft-tui --version")
  end
end
