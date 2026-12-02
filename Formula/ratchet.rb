class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.2/ratchet-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "5938942d680f5872a054a0219eacaddbd967b1206619487d82a267254671d122"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.2/ratchet-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "01466d4ac68f9b95cce66e21e3b7d66eae724ff272a735f79bc453101c01a7c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.2/ratchet-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd5524bc5140eab0e5968f280bf0ac0f0b266da035117fda25fd4ea2f7dfcc6a"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.2/ratchet-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b82f74367e4ac5bb8e85fcd43ed54d9176dc885e92cbd744c76acae9b3abfcd7"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
