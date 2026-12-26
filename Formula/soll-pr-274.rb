class SollPr274 < Formula
  desc "Soll preview build (PR #274)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.274.4212f782"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-4212f782/soll-pr-274-macos-arm64"
    sha256 "6003f66961b1edffed7c9a083c07e29541b83c6f410258873cc085f9de12d666"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-4212f782/soll-pr-274-linux-arm64"
      sha256 "b3a1f82105b9d2e1e4b828080568621eb71ee20bc7db7a4056d859d1a694b834"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-4212f782/soll-pr-274-linux-x64"
      sha256 "53893c78c16472b6bd5e1dcc567d6542beffb31e1a78630610074561b4709dce"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-274"
  end

  def caveats
    <<~EOS
      Experimental build from PR #274.
      Do not use in production. The binary is installed as
      `soll-pr-274` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-274", "--help"
  end
end
