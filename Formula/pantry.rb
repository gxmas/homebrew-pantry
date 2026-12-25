class Pantry < Formula
  desc "Install skills from catalogs you choose into Claude Code and Codex"
  homepage "https://github.com/gxmas/pantry"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gxmas/pantry/releases/download/v0.1.0/pantry-0.1.0-arm64-macos.tar.gz"
      sha256 "9f539067477a8a4db35a2ba7ab14f0aff261027a430fa25fdb4dea1cda4b5f5e"
    end
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.1.0/pantry-0.1.0-x86_64-macos.tar.gz"
      sha256 "6380984caaae61b405b96345b2c61324ce639646760c1d2d69059b346d49178f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gxmas/pantry/releases/download/v0.1.0/pantry-0.1.0-x86_64-linux.tar.gz"
      sha256 "16a282061341886d4994c41c15347e2f0459aa83a6e530f7d83213df37a07c49"
    end
  end

  def install
    bin.install "pantry"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pantry --version").strip
  end
end
