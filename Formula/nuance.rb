# Rendered by scripts/ci/distro.nu and pushed to sorinirimies/homebrew-tap.
class Nuance < Formula
  desc "Themeable, git-aware Nushell prompt with a live-preview theme picker"
  homepage "https://github.com/sorinirimies/nuance"
  license "MIT"

  depends_on "nushell"

  on_macos do
    on_arm do
      url "https://github.com/sorinirimies/nuance/releases/download/v0.11.5/nuance-aarch64-apple-darwin.tar.gz"
      sha256 "d965bb714d899cddabb8ee8ec196ad847bfd21c087c73b6d11b62dd87d7c687d"
    end
    on_intel do
      url "https://github.com/sorinirimies/nuance/releases/download/v0.11.5/nuance-x86_64-apple-darwin.tar.gz"
      sha256 "b548ed7181813bd51245a0ce8870a8e13490447c1b3b21fce7fa2d136facc2f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sorinirimies/nuance/releases/download/v0.11.5/nuance-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6ebfb2bb370e5c6255c7d9bc5aa568be7d11e1cd1e75f3d792650da120da5a34"
    end
    on_intel do
      url "https://github.com/sorinirimies/nuance/releases/download/v0.11.5/nuance-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c71d52b0a82b86663690746b8b4671f24e39319858517a90a165986fc38dbd0"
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
