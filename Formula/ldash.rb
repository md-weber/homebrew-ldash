class Ldash < Formula
  desc "Terminal dashboard TUI for hledger — crypto portfolio, net worth, monthly income/expenses"
  homepage "https://codeberg.org/md-weber/ldash"
  license "GPL-3.0-or-later"
  version "1.2.0"

  on_macos do
    on_arm do
      url "https://codeberg.org/md-weber/ldash/releases/download/v#{version}/ldash-aarch64-apple-darwin.tar.gz"
      sha256 "cc135e1c32d58dba6d71364539eeff5c4e021a3a19bd83d0d1f5c97e6763dedd"
    end
    on_intel do
      url "https://codeberg.org/md-weber/ldash/releases/download/v#{version}/ldash-x86_64-apple-darwin.tar.gz"
      sha256 "0db60191f413495b53571f595b3b0f10453c0f65fd0a2d88407746c6e778b801"
    end
  end

  def install
    bin.install "ldash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ldash --version")
  end
end
