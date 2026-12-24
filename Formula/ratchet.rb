class Ratchet < Formula
  desc "Typecheck your skills and enforce agent rules deterministically across coding-agent harnesses"
  homepage "https://github.com/itsthecsguy/ratchet"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.7.0/ratchet-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "01f501668794adccf3cd66c533db0052c8e9fed5cf7f54958621d2c424f01502"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.7.0/ratchet-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "6e379e7f825e9981ee1a139a17ea29a4e86db93f81b6123e795a30bb9dbe5713"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.7.0/ratchet-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c447d5fe94f012cef0650a183b06d64403407d645336637be6dedfa126ec03e"
    else
      url "https://github.com/itsthecsguy/ratchet/releases/download/v0.7.0/ratchet-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3283b39c0f2a55be7920991be9bd52fd7ba4c1168b3b302e32e3ba7ad5c6bb69"
    end
  end

  def install
    bin.install "ratchet"
  end

  test do
    assert_match "ratchet #{version}", shell_output("#{bin}/ratchet --version")
  end
end
