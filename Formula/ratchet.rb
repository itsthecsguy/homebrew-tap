class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.7/ratchet-v0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "224cdbfa6263e533367773d3cc9e4347cfbb8ab23b5cabe5cdb1ee935fb03958"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.7/ratchet-v0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "6883493cf0d1c4d46ee57eb1f9b0ad6f752e76d58cccfd3e2b5d9d653100e295"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.7/ratchet-v0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f082b8ee883d4fe051e66248fdc1e3c723ae816c2311f0daa0ccf83fb56693b5"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.7/ratchet-v0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31e4274815f17e31589d0ff6086078d1327ed8192522272974a6543453cbbfa9"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
