class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.4.0/ratchet-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "abb9b20ba44def47342e30346abef380cf45d615cdfecadb27f88a1bfd113da6"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.4.0/ratchet-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "c62bc4501f77a7c099f85d54d2a57a8d1a1fa4ac993db5f370fa7ee899a5c781"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.4.0/ratchet-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e57bd2a604de77de54ef6db2f48d477f0673faef4d5f92d41d6b6f9a7dadc9bb"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.4.0/ratchet-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e54d06a36863a2a2da80240bbd8b1982067080b28e4f24327db5e7edf0bb125"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
