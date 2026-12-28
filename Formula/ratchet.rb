class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.2/ratchet-v0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "cbbf8a4bd0f8a168b4146365460409015670ce5406ad2772a6d6d363f12efcbe"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.2/ratchet-v0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "08745fb3485186704c59f3ff5cad55fd43a95a078a45019dd0e83047c9c0972c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.2/ratchet-v0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4250ad2f13d2fe44df36686d86e2d9c405dcf52ec271660616fa467e47eb30f1"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.2/ratchet-v0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c937e9cc23c06634b7378c0cce57e8ac7cd63fa9caeec293cc4d41403798caa6"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
