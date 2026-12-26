class SollPr309 < Formula
  desc "Soll preview build (PR #309)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.309.0a4f0df5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-309-0a4f0df5/soll-pr-309-macos-arm64"
    sha256 "1ed06daa7aae15bc8bc3a5cfa3a8a4e6082a83401bfc6e6031c3a62d15e6888c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-309-0a4f0df5/soll-pr-309-linux-arm64"
      sha256 "1a24ff96bb498ed806db0dd8d5e3ab53385a841556147a233df96e7df3ec84a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-309-0a4f0df5/soll-pr-309-linux-x64"
      sha256 "053b36e5c50f698825cbea434549729c597f1c7278952168670dd4e45f0bdf3f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-309"
  end

  def caveats
    <<~EOS
      Experimental build from PR #309.
      Do not use in production. The binary is installed as
      `soll-pr-309` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-309", "--help"
  end
end
