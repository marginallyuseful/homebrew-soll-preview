class SollPr315 < Formula
  desc "Soll preview build (PR #315)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.315.ace0f449"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-ace0f449/soll-pr-315-macos-arm64"
    sha256 "b0808babeebb6c80ce13c2677d8dd9f609a48d8007d816e0f777435ad87573b0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-ace0f449/soll-pr-315-linux-arm64"
      sha256 "ac0048f214144b1396f74bebb9dbc6844b94a14bbe518eb7ddd8753fb6035ead"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-ace0f449/soll-pr-315-linux-x64"
      sha256 "ec4930e513d4b28a015577378255582a7657effabc78641a30c5b3056a3b2981"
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
