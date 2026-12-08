class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.1.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.6/ratchet-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "210dbbbe5c8ca2358b070f8ad91a03e32fba2aa0dfdcdeb33568c87c753d100b"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.6/ratchet-v0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "8398f895c2014f7ef4f89fcbcd1e4fdc9613344fba306a8861f63b42fdc575fa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.6/ratchet-v0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2b3814d99ee8cf40124e10b54cce9eacebe28a38385164fbef676999573ef4d"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.6/ratchet-v0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "306cce70cb2db1fd50d4f0d7600c64aaf0e290ba7a812a6fd0bb2984a6eedbc8"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
