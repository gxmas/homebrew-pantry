class Pantry < Formula
  desc "Install skills from catalogs you choose into Claude Code and Codex"
  homepage "https://github.com/gxmas/pantry"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gxmas/pantry/releases/download/v0.6.0/pantry-0.6.0-arm64-macos.tar.gz"
      sha256 "10875a59fb8969b5690dd010503d6dba37d699f6706df8da552335c7516687d8"
    end
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.6.0/pantry-0.6.0-x86_64-macos.tar.gz"
      sha256 "39d6005da6e1193b1b50362aec9399404699d8f9d39198bf0f7ae784f5ddce21"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.6.0/pantry-0.6.0-x86_64-linux.tar.gz"
      sha256 "24518d38cb440e6c3e67bb881dca736e0efbf440e12119b8f63b4f40ed113943"
    end
  end

  def install
    bin.install "pantry"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pantry --version").strip
  end
end
