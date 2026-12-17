# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class CleansysWeb < Formula
  desc "Local web UI for system cleanup"
  homepage "https://github.com/sorinirimies/cleansys"
  version "0.27.6"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.6/cleansys-web-aarch64-apple-darwin.tar.gz"
      sha256 "51897a12695769e65881502789d3d430ea699cc6f58d39ffe9b9f7a3387c3f5a"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.6/cleansys-web-x86_64-apple-darwin.tar.gz"
      sha256 "195c17d60760aabef3a5b5e23b895f583228bf57fbbfca121b40a4615d9108e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.6/cleansys-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d73871aa61d2180bc106164b48d994f215ea882c571ec6ca0a5d8982fe283527"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.6/cleansys-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7c5a4db40b14d6f085e5e9c1797b4618e5b547175c7891a2a7583b14df8358c"
    end
  end

  def install
    bin.install "cleansys-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cleansys-web --version")
  end
end
