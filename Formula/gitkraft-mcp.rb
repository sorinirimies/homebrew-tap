# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class GitkraftMcp < Formula
  desc "Your forges for AI assistants"
  homepage "https://github.com/sorinirimies/gitkraft"
  version "1.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "18231200fb0430aab0f2a5f44ed2efd40cba80929edd53169324513b70e4c554"
    end
    on_intel do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "e42f55e3b704a4587714e37b05abd06273a42be10b356793ba6c43a3b59655bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ad2d8d90d175d04bd09be96377b17c019496c67867d743194d3a2f59a80aa65"
    end
    on_intel do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "72ca3fc029c89d1018d8d765e411bce963752f63cbea868375a971bee1dc08c3"
    end
  end

  def install
    bin.install "gitkraft-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitkraft-mcp --version")
  end
end
