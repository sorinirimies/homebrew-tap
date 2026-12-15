# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class TokenburnTui < Formula
  desc "AI token and cost usage in the terminal"
  homepage "https://github.com/sorinirimies/tokenburn"
  version "0.4.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-tui-aarch64-apple-darwin.tar.gz"
      sha256 "c47f7cb52b22715c449e922760abfe7ec31c7c52224613ec57e47ad886bd6ba1"
    end
    on_intel do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-tui-x86_64-apple-darwin.tar.gz"
      sha256 "d98093eaf4d64e31c6c66538eaea8aa0cfe251241e9767a1545ef9bf7bc162ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-tui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1406e4c333686d8ed923143a3049c600da91a8e47193c7e82882cef174f4afd"
    end
    on_intel do
      url "https://github.com/sorinirimies/tokenburn/releases/download/v0.4.7/tokenburn-tui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76f2b557cffd1c246d01ec15e8743596311e5a6ce7f618b9843dfa8e971bc8d6"
    end
  end

  def install
    bin.install "tokenburn-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenburn-tui --version")
  end
end
