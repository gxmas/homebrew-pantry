class Pantry < Formula
  desc "Install skills from catalogs you choose into Claude Code and Codex"
  homepage "https://github.com/gxmas/pantry"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gxmas/pantry/releases/download/v0.2.0/pantry-0.2.0-arm64-macos.tar.gz"
      sha256 "1d888272e973f01dfbb5d934fd7a92e8b3f4d03ab55a6fe3f797be8eeb812661"
    end
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.2.0/pantry-0.2.0-x86_64-macos.tar.gz"
      sha256 "749e4bfb7e555a006a94ae9aee91c1e27229d7c6c323a688514dda529dbcb5c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.2.0/pantry-0.2.0-x86_64-linux.tar.gz"
      sha256 "b022bacea5a6c117ec49b0cd21414c805598c3f05226403c10ab04332a85bcc8"
    end
  end

  def install
    bin.install "pantry"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pantry --version").strip
  end
end
