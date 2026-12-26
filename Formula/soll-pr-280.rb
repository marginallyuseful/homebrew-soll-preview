class SollPr280 < Formula
  desc "Soll preview build (PR #280)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.280.8ec74a35"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-280-8ec74a35/soll-pr-280-macos-arm64"
    sha256 "62914873fcd518cb14f1b8303df08e85387d34a59f26b4631668c446e74ba8d2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-280-8ec74a35/soll-pr-280-linux-arm64"
      sha256 "bd096271ffbad695153b6494e0e8a2bd621cee06da071e8299615f50d9437603"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-280-8ec74a35/soll-pr-280-linux-x64"
      sha256 "fd714af383172a676f37da98bdca6003fc24b13ea01ded670b78a9cfc400cb71"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-280"
  end

  def caveats
    <<~EOS
      Experimental build from PR #280.
      Do not use in production. The binary is installed as
      `soll-pr-280` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-280", "--help"
  end
end
