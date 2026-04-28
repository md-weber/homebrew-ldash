class Ldash < Formula
  desc "Terminal dashboard TUI for hledger — crypto portfolio, net worth, monthly income/expenses"
  homepage "https://codeberg.org/md-weber/ldash"
  license "GPL-3.0-or-later"
  version "1.1.0"

  on_macos do
    on_arm do
      url "https://codeberg.org/md-weber/ldash/releases/download/v#{version}/ldash-aarch64-apple-darwin.tar.gz"
      sha256 "8c76a68ed62aab3c8d441cbe77b9a156f226a63c865e3748cbfa4342690accbc"
    end
    on_intel do
      url "https://codeberg.org/md-weber/ldash/releases/download/v#{version}/ldash-x86_64-apple-darwin.tar.gz"
      sha256 "749af50398e66453ba2b8cebde6fadd11f36027fec8676ab1dee549c56f3b5d9"
    end
  end

  def install
    bin.install "ldash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ldash --version")
  end
end
