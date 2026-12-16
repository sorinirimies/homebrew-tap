# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class CleansysWeb < Formula
  desc "Local web UI for system cleanup"
  homepage "https://github.com/sorinirimies/cleansys"
  version "0.27.4"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.4/cleansys-web-aarch64-apple-darwin.tar.gz"
      sha256 "e7c5eaa7af9d5da449a170a4105a0d60a14d7957aec1c2de35fc78f69df7d661"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.4/cleansys-web-x86_64-apple-darwin.tar.gz"
      sha256 "0a9a2f2351ba78c930b53da05685a6f9ebeb461715a89b5de153b4963e2b37af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.4/cleansys-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a11a34d71cc6395448b048a99d569ecd563eab958c1c03e4db3e61dca93f30b"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.4/cleansys-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be252baee47205d10253ff5721d20c30a377ca6588e0acd95f4f93ab33241acf"
    end
  end

  def install
    bin.install "cleansys-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cleansys-web --version")
  end
end
