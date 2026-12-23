class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.5.0/ratchet-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "a383aedcd2c1d5012775832f1164769aa2d7d5902c945d34b7ac6c04ae371bd6"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.5.0/ratchet-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "27b0134146b19f76277e4165b5bd2e4578230f25316dfe8657bc6990f5d8b556"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.5.0/ratchet-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e093abb2dfccac1169a4dcc87e10789f94ed88e2e0d4faf3611c75b732267364"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.5.0/ratchet-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6fda1aab6855539f499f870efae083aa25a62f0077cc52bcfd053918e8ecae91"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
