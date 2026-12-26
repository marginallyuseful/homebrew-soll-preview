class SollPr315 < Formula
  desc "Soll preview build (PR #315)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.315.3f4d4caf"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-3f4d4caf/soll-pr-315-macos-arm64"
    sha256 "3d9c657c3516e28701d957b4f9d7cf682ea717909fcc746d2b077f71db071cfa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-3f4d4caf/soll-pr-315-linux-arm64"
      sha256 "7de6e1cd49e412a2994f853340b80c72b52dde2732977c8b62865e237a41bf6c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-3f4d4caf/soll-pr-315-linux-x64"
      sha256 "a702db11297889e9c195a32c08b0a9ced10c63c4926afb97607780b20a7d51ba"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-315"
  end

  def caveats
    <<~EOS
      Experimental build from PR #315.
      Do not use in production. The binary is installed as
      `soll-pr-315` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-315", "--help"
  end
end
