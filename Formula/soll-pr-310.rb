class SollPr310 < Formula
  desc "Soll preview build (PR #310)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.310.958278c9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-958278c9/soll-pr-310-macos-arm64"
    sha256 "24684d4b66e0a17c581f2450b9062ca1327cc6db05f5478785e5ed5686e3efce"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-958278c9/soll-pr-310-linux-arm64"
      sha256 "2aca6f843b18eac79287c174dcc4f6605f7b4299972d5e6f1535c4a73b6a441b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-958278c9/soll-pr-310-linux-x64"
      sha256 "511da89970fac4c3dd5799a53710c1267e64820fdf415f58d75e99e0f1aca673"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-310"
  end

  def caveats
    <<~EOS
      Experimental build from PR #310.
      Do not use in production. The binary is installed as
      `soll-pr-310` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-310", "--help"
  end
end
