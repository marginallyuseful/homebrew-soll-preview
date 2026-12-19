class SollPr170 < Formula
  desc "Soll preview build (PR #170)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.170.81084a5e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-81084a5e/soll-pr-170-macos-arm64"
    sha256 "a4380f4f41b45855f7743f156df1f6ab3c5501772e281b651de847ce28e10c7e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-81084a5e/soll-pr-170-linux-arm64"
      sha256 "1a08cc263a4300fa4e3bd1ad90af41f1cdc0e70825c593e353428db5c6afc41c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-81084a5e/soll-pr-170-linux-x64"
      sha256 "35f3309373b058d5db76186e8040d3d49b4b2223204c19481ab2eed15ee186dd"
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
