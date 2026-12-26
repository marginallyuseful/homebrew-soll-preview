class SollPr315 < Formula
  desc "Soll preview build (PR #315)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.315.4abdfbcd"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-4abdfbcd/soll-pr-315-macos-arm64"
    sha256 "309248ab154791c56009e80bc05105b2035465acb916dab02b7092c067abf344"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-4abdfbcd/soll-pr-315-linux-arm64"
      sha256 "6c7b431f18dcebe206970d6469883c7d80d3b3c7331f2287ce295a842de05c9b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-4abdfbcd/soll-pr-315-linux-x64"
      sha256 "97e06dbfc64eddb6497fecd301fb2bd861c35dd7ef9183c10d5fe8cd31f602ff"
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
