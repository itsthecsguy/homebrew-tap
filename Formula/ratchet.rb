class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.3.0/ratchet-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "8f8b03da255e4864fc377ef063c7fc2278bcaf81498f6346226bbbcdb548b63a"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.3.0/ratchet-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "1be9e1ba3e0ff1f177ae23045a4301d29c2a43b2b3b8b20898007b546eefa0e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.3.0/ratchet-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e180934648bc2f420ebd27c19e2492f09856cb8dca45b09c506ffcddea3e802c"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.3.0/ratchet-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c7dd908ddfc353c9475ab570a4847c4a591648acb81cd65e0cc7e5f88dc7974"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
