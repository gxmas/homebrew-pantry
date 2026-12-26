class Pantry < Formula
  desc "Install skills from catalogs you choose into Claude Code and Codex"
  homepage "https://github.com/gxmas/pantry"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gxmas/pantry/releases/download/v0.4.0/pantry-0.4.0-arm64-macos.tar.gz"
      sha256 "6a058c906e86771ef210eb0a0029ace1ab35b01ed117a406afb05e433321bf68"
    end
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.4.0/pantry-0.4.0-x86_64-macos.tar.gz"
      sha256 "4440e31d24c1328f21332052a0d48c01fd40c43fea748f488afc52d0f659c87f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.4.0/pantry-0.4.0-x86_64-linux.tar.gz"
      sha256 "28a0091f8d8b2b18022b3009f12366a09a60ac3eae368a7358f64e016f9ac5dc"
    end
  end

  def install
    bin.install "pantry"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pantry --version").strip
  end
end
