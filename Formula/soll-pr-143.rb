class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.c881a9ba"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-c881a9ba/soll-pr-143-macos-arm64"
    sha256 "8d4414cdf3d2df1d9854afe7a3a69f462ce905b62d0cc463f725e05650cb04ce"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-c881a9ba/soll-pr-143-linux-arm64"
      sha256 "231af9da2a4fdb7ab2469f2291a9217417bc60e6b9d640c9dce67dae46204d42"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-c881a9ba/soll-pr-143-linux-x64"
      sha256 "b9f4a3cab067a4e408dee4fc4dc9c63d39b6af31df7424a5dd2d4691432ef334"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-143"
  end

  def caveats
    <<~EOS
      Experimental build from PR #143.
      Do not use in production. The binary is installed as
      `soll-pr-143` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-143", "--help"
  end
end
