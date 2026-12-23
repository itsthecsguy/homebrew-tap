class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.6.0/ratchet-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "be7687f60855101cafe16d8ba5f41b53ac0a1bde4b85672e297f0e046e859ed1"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.6.0/ratchet-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "f44e98e906dbfe45d2a7110e3d4f0f2870defe1ab89ac1f68dfa4d3a5cdcdad8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.6.0/ratchet-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ac415fbc0ee38b2cadf5c11dfc5a314d1949894b4126936d9810d84df99de17"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.6.0/ratchet-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f61a96fc58fa2bc6a379614c2cfa85a55ba5bde20f88204612e7e1fdf6b02de1"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
