class SollPr274 < Formula
  desc "Soll preview build (PR #274)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.274.9e627520"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-9e627520/soll-pr-274-macos-arm64"
    sha256 "91efd9d95e427b53544d0e944462712334368e134607ed11584bc78ddf3581e8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-9e627520/soll-pr-274-linux-arm64"
      sha256 "590a04a17e56be0be3cb48336eedec4403e0d418ce5f76ef1048b6aad9f20cdf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-274-9e627520/soll-pr-274-linux-x64"
      sha256 "27b9c88d355f030fb7570098b4b5ecca71f95d3006500e8158495cb51468ba1e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-274"
  end

  def caveats
    <<~EOS
      Experimental build from PR #274.
      Do not use in production. The binary is installed as
      `soll-pr-274` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-274", "--help"
  end
end
