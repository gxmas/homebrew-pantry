class Pantry < Formula
  desc "Install skills from catalogs you choose into Claude Code and Codex"
  homepage "https://github.com/gxmas/pantry"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gxmas/pantry/releases/download/v0.5.0/pantry-0.5.0-arm64-macos.tar.gz"
      sha256 "5e1aabdb6370efffde2ed5b5a8543e5ba788dc94a98560b03ca8e8ef79888dac"
    end
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.5.0/pantry-0.5.0-x86_64-macos.tar.gz"
      sha256 "c5546757d578de9eca78f2079e7e9ad1ff68350e455c242cf49093325008686a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.5.0/pantry-0.5.0-x86_64-linux.tar.gz"
      sha256 "3593625e35d8a621538156af04a09bcff3d53346e9722951b2b0c5374ff5a4e8"
    end
  end

  def install
    bin.install "pantry"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pantry --version").strip
  end
end
