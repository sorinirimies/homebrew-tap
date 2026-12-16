# Rendered by scripts/ci/distro.nu and pushed to sorinirimies/homebrew-tap.
class Nuance < Formula
  desc "Themeable, git-aware Nushell prompt with a live-preview theme picker"
  homepage "https://github.com/sorinirimies/nuance"
  license "MIT"

  depends_on "nushell"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/nuance/releases/download/v0.11.4/nuance-aarch64-apple-darwin.tar.gz"
      sha256 "b5ac2a9c51e19cbcd1a6cf0af7ce243232b3537a4b912c8c5bc98a1db1e77a98"
    end
    on_intel do
      url "https://github.com/sorinirimies/nuance/releases/download/v0.11.4/nuance-x86_64-apple-darwin.tar.gz"
      sha256 "89432f3cbeed7ea770804c49acd4990a830f49f21c959608b505c950e7df6d63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/nuance/releases/download/v0.11.4/nuance-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b4d7433fb8e75b3a285f88cd0a708c079633fe10e4b9f4080b516e8d23926b7b"
    end
    on_intel do
      url "https://github.com/sorinirimies/nuance/releases/download/v0.11.4/nuance-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08987a4bd7fdda2cbacdb10bf600865f999ab3b5a8bef4569f878718d58d2ea7"
    end
  end

  def install
    bin.install "nuance"
    generate_completions_from_executable(bin/"nuance", "completions")
  end

  def caveats
    <<~EOS
      Run any nuance command once (e.g. `nuance theme`) to install the prompt
      into Nushell's autoload directory, then open a new `nu` shell.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nuance --version")
  end
end
