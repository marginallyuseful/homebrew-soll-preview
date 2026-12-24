class SollPr259 < Formula
  desc "Soll preview build (PR #259)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.259.7d625d47"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-7d625d47/soll-pr-259-macos-arm64"
    sha256 "978114c32b3b5457598e0eb1ecf795e5364655c6a90fcef790257339b12f7865"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-7d625d47/soll-pr-259-linux-arm64"
      sha256 "d5ff80f911db1f205289eac7dd3004e9abe3c813795dddcc12ba82e182b91ef0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-7d625d47/soll-pr-259-linux-x64"
      sha256 "b5b4077d1017bd358a44218a7665cb3327372ef690faa4bdf5c5599a9c3bdd34"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-259"
  end

  def caveats
    <<~EOS
      Experimental build from PR #259.
      Do not use in production. The binary is installed as
      `soll-pr-259` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-259", "--help"
  end
end
