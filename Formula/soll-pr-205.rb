class SollPr205 < Formula
  desc "Soll preview build (PR #205)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.205.1eb378ab"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-1eb378ab/soll-pr-205-macos-arm64"
    sha256 "c0a2b3f00cfdddfa5afd48250935e25a01c35c6de24fc6a42f8402f831d1b93c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-1eb378ab/soll-pr-205-linux-arm64"
      sha256 "8210de1d465e0abdd0737bd8abb54dc306185dcaf0a786dd5dbc1f624b0019d2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-1eb378ab/soll-pr-205-linux-x64"
      sha256 "11ce2d331e26215a5ffecec4b0d5eaad3ee84f216baa698909b3052467475498"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-205"
  end

  def caveats
    <<~EOS
      Experimental build from PR #205.
      Do not use in production. The binary is installed as
      `soll-pr-205` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-205", "--help"
  end
end
