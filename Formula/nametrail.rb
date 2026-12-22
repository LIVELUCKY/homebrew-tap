class Nametrail < Formula
  desc "Code search for AI coding agents across repositories and languages"
  homepage "https://github.com/LIVELUCKY/nametrail"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LIVELUCKY/nametrail/releases/download/v0.1.3/nametrail-aarch64-apple-darwin.tar.gz"
      sha256 "b03460669f549485de992cc1f38aa3cc36d59b61ae329500b7d6155ca0802a82"
    end
    on_intel do
      url "https://github.com/LIVELUCKY/nametrail/releases/download/v0.1.3/nametrail-x86_64-apple-darwin.tar.gz"
      sha256 "5b7c6cc42a29b50fc99d187802173789863b42e5d92b4bd907da7c4ffe513aba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LIVELUCKY/nametrail/releases/download/v0.1.3/nametrail-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4879e540ab8e491f6a6582b91ccc894a0d7f2968d588eeda42a53aa4f1e1d26"
    end
    on_intel do
      url "https://github.com/LIVELUCKY/nametrail/releases/download/v0.1.3/nametrail-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "914042bc7dacef49d7046d3cbf42e067f464e79d7ff9ce6f28f60b7447a6035b"
    end
  end

  def install
    bin.install "nametrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nametrail --version")
  end
end
