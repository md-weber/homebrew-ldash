class Ldash < Formula
  desc "Terminal dashboard TUI for hledger — crypto portfolio, net worth, monthly income/expenses"
  homepage "https://github.com/md-weber/ldash"
  license "GPL-3.0-or-later"
  version "1.5.0"

  on_macos do
    on_arm do
      url "https://github.com/md-weber/ldash/releases/download/v#{version}/ldash-aarch64-apple-darwin.tar.gz"
      sha256 "0f6e4b4f0e2a361a25d4114afc8e4b8a8177f89fac306242f2ba73f18d39b88a"
    end
    on_intel do
      url "https://github.com/md-weber/ldash/releases/download/v#{version}/ldash-x86_64-apple-darwin.tar.gz"
      sha256 "bfcbddd3fde7e91512a3f2f0ea18c49446b0206d05f5ff67388f0c63cb779d42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/md-weber/ldash/releases/download/v#{version}/ldash-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b16370754bc30ec8745d1c8220b3980699ab3ddaede23506e33fda44dd06a681"
    end
    on_intel do
      url "https://github.com/md-weber/ldash/releases/download/v#{version}/ldash-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7336bd7612368be7e508db6733e8c066c25656a343deab6406384da6a2701817"
    end
  end

  def install
    bin.install "ldash"
    man1.install "ldash.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ldash --version")
  end
end
