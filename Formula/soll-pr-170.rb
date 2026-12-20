class SollPr170 < Formula
  desc "Soll preview build (PR #170)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.170.b05bfb72"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-b05bfb72/soll-pr-170-macos-arm64"
    sha256 "534933071eeedf3b2a32e0aebceefada0d7bdea5b5c9c8401dedf920d74e892f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-b05bfb72/soll-pr-170-linux-arm64"
      sha256 "bef3a06bd99cb49324458aa69dc3fd460a4a106ec58329c16b0e388cf7b09af4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-b05bfb72/soll-pr-170-linux-x64"
      sha256 "2bf0261f8fafd4fe933c3fda02771e63322fdbee520994f72a5090a2b3961fe1"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-170"
  end

  def caveats
    <<~EOS
      Experimental build from PR #170.
      Do not use in production. The binary is installed as
      `soll-pr-170` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-170", "--help"
  end
end
