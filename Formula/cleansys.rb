# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class Cleansys < Formula
  desc "Terminal UI and CLI system cleaner"
  homepage "https://github.com/sorinirimies/cleansys"
  version "0.27.5"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.5/cleansys-aarch64-apple-darwin.tar.gz"
      sha256 "c01b26e3f06d2b05ab72e2679ea57b7c8cfab6e8214ae1f115d6be95f990ae55"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.5/cleansys-x86_64-apple-darwin.tar.gz"
      sha256 "0ce202ec3bf22a6d01b59025ea48d5d1ec9f6aebec459c2970ff1c22939d0e7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.5/cleansys-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8625ceaec5abf876cd11689d3aaa66c3017f9169cb9d826f6ee98500cba83be"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.5/cleansys-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b836dfdc10df23229fe7d0e66924ca6e3b73fa9b5705b18fdd1173cdae46d3ff"
    end
  end

  def install
    bin.install "cleansys"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cleansys --version")
  end
end
