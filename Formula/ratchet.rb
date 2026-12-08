class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.0/ratchet-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "6a830f1eb2dbfa4454fe1e3b7573962e90f6502c3a2746bf247c4c0acde363d8"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.0/ratchet-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "1f7c71a771d266a92907fe375817e1d08185e0e2f183e6542524d2a4a4f9d7e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.0/ratchet-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a799ff493b70f45a1f04e658f39de4ef221c589b3d760659685b5c0a49cecf5"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.2.0/ratchet-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46abc9da9493a0066a4959b7cb9a0571555376c09dad5c210ee56d6eb56f380d"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
