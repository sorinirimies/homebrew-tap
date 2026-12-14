# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class FlashkraftWeb < Formula
  desc "Local web dashboard to write OS images to USB drives"
  homepage "https://github.com/sorinirimies/flashkraft"
  version "3.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/flashkraft/releases/download/v3.0.4/flashkraft-web-aarch64-apple-darwin.tar.gz"
      sha256 "f710164f7f0b4f1746d7803757c4cda43f7cd510715611be077d17e48b3446c0"
    end
    on_intel do
      url "https://github.com/sorinirimies/flashkraft/releases/download/v3.0.4/flashkraft-web-x86_64-apple-darwin.tar.gz"
      sha256 "cc521a3dfadf9f7f4d75d4c7d8137154d52a48c20e5281b10a704e95226178e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/flashkraft/releases/download/v3.0.4/flashkraft-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7b5d733d656ed298ddf30f1e22096a30f15db13a69b25720148a19855b89d64"
    end
    on_intel do
      url "https://github.com/sorinirimies/flashkraft/releases/download/v3.0.4/flashkraft-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8b277583d3b368034cf7315efc8806007854f7b37296026d037ceaf3cdb09c3"
    end
  end

  def install
    bin.install "flashkraft-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flashkraft-web --version")
  end
end
