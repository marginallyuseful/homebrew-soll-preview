class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.7dbebd7b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-7dbebd7b/soll-pr-316-macos-arm64"
    sha256 "16540eb6b2ae79ea12433d5b35389e2b0d75616d1032942da09cb87a220da681"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-7dbebd7b/soll-pr-316-linux-arm64"
      sha256 "9361cfe7b27b0abffad2ecd289d3396645bf48ccd8824c1c1121482ddcb291e2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-7dbebd7b/soll-pr-316-linux-x64"
      sha256 "61a64a4c65d201311ef40b419df4688b1f0d135588e9ce072f8a1eb26946879d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-316"
  end

  def caveats
    <<~EOS
      Experimental build from PR #316.
      Do not use in production. The binary is installed as
      `soll-pr-316` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-316", "--help"
  end
end
