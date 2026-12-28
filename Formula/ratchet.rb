class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.8.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.3/ratchet-v0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "27c240279f36862821c7debd65b70c494f94fb9fe6eef4b0e9bc63da72125aa9"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.3/ratchet-v0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "97eeb348149112f6cace92a9be722a642912c623810ca0d21d368f60a243fb5a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.3/ratchet-v0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90bb57e5f1ef972a7067b405f8894cfb415028e2ba126b152d7e4d46ebb9581a"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.8.3/ratchet-v0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "816fc1c1247090bcf53cf6591a9dc56d6bb92c5963922e9927bc852bb0f43d9d"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
