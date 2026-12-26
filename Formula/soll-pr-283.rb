class SollPr283 < Formula
  desc "Soll preview build (PR #283)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.283.41ba427d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-283-41ba427d/soll-pr-283-macos-arm64"
    sha256 "f0598cf733b0e69a60788ec01a2658f60f7062f14df019275447aa09cfc4b129"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-283-41ba427d/soll-pr-283-linux-arm64"
      sha256 "70774f66954ddecc74cc68ef61f3f027d2d0c80d1093483640176a585f28654a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-283-41ba427d/soll-pr-283-linux-x64"
      sha256 "04136cf6391c69a5429c211aeab7d1c70f19b9d2b875c84adbc7373f72842f88"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-283"
  end

  def caveats
    <<~EOS
      Experimental build from PR #283.
      Do not use in production. The binary is installed as
      `soll-pr-283` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-283", "--help"
  end
end
