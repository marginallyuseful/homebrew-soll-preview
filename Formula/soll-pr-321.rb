class SollPr321 < Formula
  desc "Soll preview build (PR #321)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.321.08a8c5a2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-08a8c5a2/soll-pr-321-macos-arm64"
    sha256 "a215205f8b9bda7dce6d99b93efb9a2da73fc9d18b41ead811769b298ec2a8ce"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-08a8c5a2/soll-pr-321-linux-arm64"
      sha256 "f5b533bb0867f8ed7f99e643a7cab2ef30f57f977eeef682472ef25839dd1a8e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-08a8c5a2/soll-pr-321-linux-x64"
      sha256 "ba0bf633d0dbbd5e51189ccdbd79dcbb83e73ee0ad066000edf9a44575050d88"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-321"
  end

  def caveats
    <<~EOS
      Experimental build from PR #321.
      Do not use in production. The binary is installed as
      `soll-pr-321` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-321", "--help"
  end
end
