class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.6.1/ratchet-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "3a2c8e9453c5fe85a42355507d675f3d59d1f9c41a55f1e5ba86b4a78db159a7"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.6.1/ratchet-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "6eb658ca2231c0920b68ae9c715b407bbdb68cd161a55036305cbe73fb5e53d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.6.1/ratchet-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "232ae5a0e9080e39cc1b982cee50155c6d9da0592384bacb19745ebb8d31ed3a"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.6.1/ratchet-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25290154fe8bca73e19af84960aa81e22674be3e3132f6d7e0ccd07e93986dc2"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
