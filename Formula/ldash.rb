class Ldash < Formula
  desc "Terminal dashboard TUI for hledger — crypto portfolio, net worth, monthly income/expenses"
  homepage "https://codeberg.org/md-weber/hledger_dashboard"
  license "GPL-3.0-or-later"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://codeberg.org/md-weber/hledger_dashboard/releases/download/v#{version}/ldash-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_aarch64_SHA256"
    end
    on_intel do
      url "https://codeberg.org/md-weber/hledger_dashboard/releases/download/v#{version}/ldash-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_x86_64_SHA256"
    end
  end

  def install
    bin.install "ldash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ldash --version")
  end
end
