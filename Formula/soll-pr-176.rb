class SollPr176 < Formula
  desc "Soll preview build (PR #176)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.176.05926e56"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-176-05926e56/soll-pr-176-macos-arm64"
    sha256 "78e5f12e4dfbbc9e697dbc8f9895deeeed3888ad53414fe799215ea101d246d7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-176-05926e56/soll-pr-176-linux-arm64"
      sha256 "41cbea7c48a29c83250b3cd7750f868b5affd47fca47d127fb4da56593a11f29"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-176-05926e56/soll-pr-176-linux-x64"
      sha256 "13bbb79b90aac6c67c43128e4413160995d040bc5b642cc975e60e8986991374"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-176"
  end

  def caveats
    <<~EOS
      Experimental build from PR #176.
      Do not use in production. The binary is installed as
      `soll-pr-176` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-176", "--help"
  end
end
