class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.2/ratchet-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "b80f5616ee0b187915c0c6295e047576dcdde15de14f316709ccabd0f12e1891"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.2/ratchet-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "dcbcc8fa8f54ea345a53fbe419c62ff6881f7ba26ae100cc7923394882ad9eb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.2/ratchet-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81b76e4c49ae2c187244cea84e3281af511d2560b6a2257889d1cac062b86d24"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.2/ratchet-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a886a597a767fe5b4ed4856c1036b74495df2f886a939a0e5b76b9753c85a5a"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
