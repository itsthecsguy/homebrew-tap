class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.1/ratchet-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "7d0aba9c268232bbe5f02f91a409f012dde6524d257422b349219aeecb6c133a"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.1/ratchet-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "d35d9ca206f25cb8d29a68223bedbcab365e6828367103d3afd45320691e929e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.1/ratchet-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ffe4087f4c9a3f451fe933334558173c0caa9f9b85d25dba68892402ff414cb"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.1/ratchet-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cb87fef4fc76be1d11872cf9e63ff4ff09cf478eb197987e4af7158b43dd571"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
