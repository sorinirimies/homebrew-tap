# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class TokenburnWeb < Formula
  desc "Local dashboard of AI token and cost usage"
  homepage "https://github.com/sorinirimies/tokenburn"
  version "0.4.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-web-aarch64-apple-darwin.tar.gz"
      sha256 "a7bcbb790c557302a20601664d3265122597db3a280ada107a01421cf789e36a"
    end
    on_intel do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-web-x86_64-apple-darwin.tar.gz"
      sha256 "5273bdc45db54e94d3f168a3335ae2d3ca7f99a78239f2119ea4ab3a3ad2c88b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f8eda81b2c88f0b1a5c5816b7a258548113e1b76e055bfa6d3f1ac7242b8d6c"
    end
    on_intel do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7881b305501acaa35bac2d9cdf6ea30b4d61fbc1edf1704e0edfb15204b6e4ee"
    end
  end

  def install
    bin.install "tokenburn-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenburn-web --version")
  end
end
