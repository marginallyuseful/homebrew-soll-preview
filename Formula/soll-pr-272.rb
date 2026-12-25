class SollPr272 < Formula
  desc "Soll preview build (PR #272)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.272.3bd5b93a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-3bd5b93a/soll-pr-272-macos-arm64"
    sha256 "35c7b366a76728efbc976627d6825e412a677cdabf1b8ac2746257d4911a4cab"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-3bd5b93a/soll-pr-272-linux-arm64"
      sha256 "6be4dfc7d9a7bc919e37178399647745e399985270c58ef4d57e44e869ea2794"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-3bd5b93a/soll-pr-272-linux-x64"
      sha256 "b432648e81b838c182ebfc5cb22bee1bd2277405f9ff51476d64ffbd46b30b55"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-272"
  end

  def caveats
    <<~EOS
      Experimental build from PR #272.
      Do not use in production. The binary is installed as
      `soll-pr-272` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-272", "--help"
  end
end
