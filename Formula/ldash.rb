class Ldash < Formula
  desc "Terminal dashboard TUI for hledger — crypto portfolio, net worth, monthly income/expenses"
  homepage "https://codeberg.org/md-weber/ldash"
  license "GPL-3.0-or-later"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://codeberg.org/md-weber/ldash/releases/download/v#{version}/ldash-aarch64-apple-darwin.tar.gz"
      sha256 "1770d6433b26b3d263b3166826fe46e362da7230c412e5f7aaf6771955cad74c"
    end
    on_intel do
      url "https://codeberg.org/md-weber/ldash/releases/download/v#{version}/ldash-x86_64-apple-darwin.tar.gz"
      sha256 "34e321bbde5af2b0db9a00f2252b772b43931db0834e492affd2b3cbc3c891da"
    end
  end

  def install
    bin.install "ldash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ldash --version")
  end
end
