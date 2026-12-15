# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class CleansysWeb < Formula
  desc "Local web UI for system cleanup"
  homepage "https://github.com/sorinirimies/cleansys"
  version "0.27.2"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.2/cleansys-web-aarch64-apple-darwin.tar.gz"
      sha256 "4c4b187ada57ab58aa3f90133243ffe4994651706add44591c3dd924d84bd0d9"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.2/cleansys-web-x86_64-apple-darwin.tar.gz"
      sha256 "a89d314855de2d0bebb8d874f73945e687663e1308b6095876cf8052bc5c9cda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.2/cleansys-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2043c0273ec4849547972af9c1d9d3751604cc52ab124bd12405121bc86e19bf"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.2/cleansys-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d04ba91bf36a95de2dcbb02e28d078bdf081967b31a17c234f5ef01251821cf"
    end
  end

  def install
    bin.install "cleansys-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cleansys-web --version")
  end
end
