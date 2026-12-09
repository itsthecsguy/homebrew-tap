class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.1/ratchet-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "2879f5ac10ee192db33b975e1f079d083c78c9f9f2a14adac9868500f46f8a66"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.1/ratchet-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "8146c124de192525f89ba4a25bda4f1d8f6d3c5e46993917594b25d67a5752ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.1/ratchet-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c507ac35d79cbd4f1aa6042a45342a5e739d7533c49b48101c7af773d28fe63a"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.1/ratchet-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e70f940cb80faf5b296a971c62b952ef3601fa896aec8c020be7e8e7d979d116"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
