class Ldash < Formula
  desc "Terminal dashboard TUI for hledger — crypto portfolio, net worth, monthly income/expenses"
  homepage "https://codeberg.org/md-weber/ldash"
  license "GPL-3.0-or-later"
  version "1.3.1"

  on_macos do
    on_arm do
      url "https://codeberg.org/md-weber/ldash/releases/download/v#{version}/ldash-aarch64-apple-darwin.tar.gz"
      sha256 "da6b88f7a94d77ba6ae54ac1ea14021c35c813856deda1f8a05496b1a5355938"
    end
    on_intel do
      url "https://codeberg.org/md-weber/ldash/releases/download/v#{version}/ldash-x86_64-apple-darwin.tar.gz"
      sha256 "5ba1ffa29bbb7c1702ab404f64d7db59a3cdb8a176cd32d6ac5274f27727a9d0"
    end
  end

  def install
    bin.install "ldash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ldash --version")
  end
end
