class SollPr151 < Formula
  desc "Soll preview build (PR #151)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.151.1a9b0a93"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-151-1a9b0a93/soll-pr-151-macos-arm64"
    sha256 "3c7353249a22de9ac8089281c6464ecdd913f818970c4de5c3b5a658156cba1d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-151-1a9b0a93/soll-pr-151-linux-arm64"
      sha256 "0873059cb203b34d373df9f43754e23bd76436d7c406a8cdb7846448c153db9e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-151-1a9b0a93/soll-pr-151-linux-x64"
      sha256 "cca6b47a018740bb014131e35d2663c1c8f9d047b03ba1d6a7e5010b07117a3c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-151"
  end

  def caveats
    <<~EOS
      Experimental build from PR #151.
      Do not use in production. The binary is installed as
      `soll-pr-151` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-151", "--help"
  end
end
