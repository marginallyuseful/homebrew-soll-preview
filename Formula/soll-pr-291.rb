class SollPr291 < Formula
  desc "Soll preview build (PR #291)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.291.97d7e888"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-291-97d7e888/soll-pr-291-macos-arm64"
    sha256 "48e294d2937dbc066634d2b9a0c3de38df292e411ebeba3b08a7d473e8258078"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-291-97d7e888/soll-pr-291-linux-arm64"
      sha256 "0b945db436f199444e2ec6e14a748c343fc28c5856254e26abbdd49ba0ccaa83"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-291-97d7e888/soll-pr-291-linux-x64"
      sha256 "750ed15f8fe97fff308c77893de93ff886f48605677ac8b066439a79b9d763ac"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-291"
  end

  def caveats
    <<~EOS
      Experimental build from PR #291.
      Do not use in production. The binary is installed as
      `soll-pr-291` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-291", "--help"
  end
end
