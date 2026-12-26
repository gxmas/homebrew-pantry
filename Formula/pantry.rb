class Pantry < Formula
  desc "Install skills from catalogs you choose into Claude Code and Codex"
  homepage "https://github.com/gxmas/pantry"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gxmas/pantry/releases/download/v0.3.0/pantry-0.3.0-arm64-macos.tar.gz"
      sha256 "36286dbfe206cafc3d7ce3637898f8fd97d5e19e284da902d66ba62722787510"
    end
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.3.0/pantry-0.3.0-x86_64-macos.tar.gz"
      sha256 "96768f0da4aa6403306f0dca0cec1aa971253af97b5d0a475ca4a119ed72d100"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.3.0/pantry-0.3.0-x86_64-linux.tar.gz"
      sha256 "4a8165e92a8e6d0ffc064e882a7ec371458cffede8e1ef96bcba8dbfd862d62c"
    end
  end

  def install
    bin.install "pantry"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pantry --version").strip
  end
end
