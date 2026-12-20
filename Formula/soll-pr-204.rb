class SollPr204 < Formula
  desc "Soll preview build (PR #204)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.204.a9bc4998"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-a9bc4998/soll-pr-204-macos-arm64"
    sha256 "72f32e3264b7d4e44d265a4d84e0495cb355c4dd9cc87b84677fee6f98a704cc"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-a9bc4998/soll-pr-204-linux-arm64"
      sha256 "9069d74df5795325b338b7d5d622d1e79a22986fa31a997ddd8cca47e1c1fca4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-a9bc4998/soll-pr-204-linux-x64"
      sha256 "4c2893b3d7eb5f7db5e11d881b9daba23f5e6c26e7e0a8d763cf0c4de7f57a5c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-204"
  end

  def caveats
    <<~EOS
      Experimental build from PR #204.
      Do not use in production. The binary is installed as
      `soll-pr-204` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-204", "--help"
  end
end
