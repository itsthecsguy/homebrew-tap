class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.1.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.5/ratchet-v0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "0ae9728ec3cde12c756a9b09dfe87711327f16b043cb4c5705914aa1e0430597"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.5/ratchet-v0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "d0c1851ac29692702f430ee48bf07dd0a5e984e423ed8c5b5f48d54c7a69d428"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.5/ratchet-v0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fddbca6c973693d0b2b1a0851b94997a558d93e2d3228a1ee434388eef221c96"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.1.5/ratchet-v0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3ac747daf6a5ef27054aacac41d4dae4e4edf5cf64dd8000be1813909a2a083"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
