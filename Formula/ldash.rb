class Ldash < Formula
  desc "Terminal dashboard TUI for hledger — crypto portfolio, net worth, monthly income/expenses"
  homepage "https://github.com/md-weber/ldash"
  license "GPL-3.0-or-later"
  version "1.6.0"

  on_macos do
    on_arm do
      url "https://github.com/md-weber/ldash/releases/download/v#{version}/ldash-aarch64-apple-darwin.tar.gz"
      sha256 "998ed1505294b94528a48ef50696be2191ee0239d7ba0135b3ca337ab104ea20"
    end
    on_intel do
      url "https://github.com/md-weber/ldash/releases/download/v#{version}/ldash-x86_64-apple-darwin.tar.gz"
      sha256 "0cde51d58a21852c46566bd642e93f659dbf4b10886085cf4bb6237e289ac8e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/md-weber/ldash/releases/download/v#{version}/ldash-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3cdf5f177959f3d39a5f54bd0b3dcfb9c6be6b407515e54771f0be1ad7474a5f"
    end
    on_intel do
      url "https://github.com/md-weber/ldash/releases/download/v#{version}/ldash-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1f30a1712088880c540b66262ab06b55392786466d49458026c42bf7b73941f"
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
