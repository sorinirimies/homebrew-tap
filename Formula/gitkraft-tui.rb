# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class GitkraftTui < Formula
  desc "Terminal Git IDE (Ratatui)"
  homepage "https://github.com/sorinirimies/gitkraft"
  version "1.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-tui-aarch64-apple-darwin.tar.gz"
      sha256 "e1424310ad7041f41aafecbef98cb1f545cbc054ec285d663df382ce21ac375a"
    end
    on_intel do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-tui-x86_64-apple-darwin.tar.gz"
      sha256 "646f6814a4e0d47dd68f748617e61466370009c6d36085f381af1967e80b1b37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-tui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c25abb43555b49f16a5ae50572b626332a8e4f41e8e742d907a43b54b2df534"
    end
    on_intel do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-tui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e07b68a63a1cfdd234c42fc18607cb99a0e4139d815fa74ff67e699c0f0b5f5"
    end
  end

  def install
    bin.install "gitkraft-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitkraft-tui --version")
  end
end
