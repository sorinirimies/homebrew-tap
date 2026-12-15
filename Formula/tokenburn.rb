# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class Tokenburn < Formula
  desc "AI token and cost usage report for scripts"
  homepage "https://github.com/sorinirimies/tokenburn"
  version "0.4.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-aarch64-apple-darwin.tar.gz"
      sha256 "3f0ce7c5c930d7c04c4445ae3fdaa199ef09c1bcf8feb34f6c391a6c5a2bc791"
    end
    on_intel do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-x86_64-apple-darwin.tar.gz"
      sha256 "2e695ff9402f1268676695f6f4e0507c84b225b86a94966451f6f0ddf5ac025a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e85b85b03ab955540dbe419b15358bda4550a814b8741020fd27e93ca91e387"
    end
    on_intel do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c94896c790ece7dc350448dafcbc2a6136aaf85c6b528c37623015b9278bf7a2"
    end
  end

  def install
    bin.install "tokenburn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenburn --version")
  end
end
