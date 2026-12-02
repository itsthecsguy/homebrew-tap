class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.4/ratchet-v0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "81a16b56ab7c56adfc703cecd829d5240573f0b2f897c3f916772a977bd44c99"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.4/ratchet-v0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "cbbfaadb1e087b41650d405cbba055b110273545e0d7052fd423ee0e25ad7d2f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.4/ratchet-v0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "164cf78850d42aa7621aa3d740b05878abbc16f7906f18914b4f828ecf9aec56"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.4/ratchet-v0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b39f0b4fdbc4666da8f439330899095671246e89b428162d3c6a760ff983bf54"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
