class SollPr274 < Formula
  desc "Soll preview build (PR #274)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.274.d5ea4d3f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-d5ea4d3f/soll-pr-274-macos-arm64"
    sha256 "1b81291a129acb97453db7859b37d6aeab0a581544f6b6a99c10956bfc7ce77f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-d5ea4d3f/soll-pr-274-linux-arm64"
      sha256 "0e32789acf99818908621a2d129a955aba3ea8110870a1b80ed33435ddaf1fd3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-d5ea4d3f/soll-pr-274-linux-x64"
      sha256 "c1bfccd93935dc0d44123e5135f88f0c9f3ead17b6ed226f3c6f7545130ecedb"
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
