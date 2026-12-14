# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class GitkraftWeb < Formula
  desc "Your forges on localhost (Topcoat)"
  homepage "https://github.com/sorinirimies/gitkraft"
  version "1.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-web-aarch64-apple-darwin.tar.gz"
      sha256 "9b329a0ae402a5d820c6df55dc1e9a932479452c197a4af25adcb1e68122d934"
    end
    on_intel do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-web-x86_64-apple-darwin.tar.gz"
      sha256 "3a3dfb02c972bac3ed8cecc005bdfdabb9cf9ecae139589726086899004fd86d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8e8e5e24afefb2a026f83ee658f7e96fcbd8884ec2ea9c31ddeff5f53f5d33e"
    end
    on_intel do
      url "https://github.com/sorinirimies/gitkraft/releases/download/v1.6.2/gitkraft-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f68314b8df1f3d2a66bf564c7c4506e54152e97167d3ecd3a9cbec3172af8c5"
    end
  end

  def install
    bin.install "gitkraft-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitkraft-web --version")
  end
end
