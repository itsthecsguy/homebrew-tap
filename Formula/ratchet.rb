class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.3/ratchet-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "e3847d6e6ee54914cdda6ca1c9cc44a514ad09456d29663524c9ba2ee58565a7"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.3/ratchet-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "ccafc3e6a496516ee299aa368626dd78239408d21c48a6245fc71fa0a97bded1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.3/ratchet-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07a38aab1c6831d78a7fbb303e2202b82b89c941fb3ff7bfa850dfb504ec3e72"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.3/ratchet-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8887b34a38bca05461728a6baccb854f20c567c6e532680a049ee797ce297628"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
