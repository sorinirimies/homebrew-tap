# Rendered by scripts/ci/stores.nu and pushed to sorinirimies/homebrew-tap.
class Cleansys < Formula
  desc "Terminal UI and CLI system cleaner"
  homepage "https://github.com/sorinirimies/cleansys"
  version "0.27.2"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.2/cleansys-aarch64-apple-darwin.tar.gz"
      sha256 "7aa678d858ab28dd51121e419e09f46f15330c75ee1f0669c419b43fefd9e397"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.2/cleansys-x86_64-apple-darwin.tar.gz"
      sha256 "2758e218974bec02dda8fd6249e8b781a57d15720ee3498ba53349592b9648cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.2/cleansys-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fef7e91e71ae0385650febd91d56705a3b1561111108d2ebfd902609cb4c73fa"
    end
    on_intel do
      url "https://github.com/sorinirimies/cleansys/releases/download/v0.27.2/cleansys-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abdba6826830c73d952cfe07f722e0d76458887fd38d0a9e26630ef00161916f"
    end
  end

  def install
    bin.install "cleansys"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cleansys --version")
  end
end
