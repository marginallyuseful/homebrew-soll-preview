class SollPr272 < Formula
  desc "Soll preview build (PR #272)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.272.5703bd18"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-5703bd18/soll-pr-272-macos-arm64"
    sha256 "12668421b6e5abab4ff0fa03a51e94205204ef9123af1fc23ee40b68e165b7eb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-5703bd18/soll-pr-272-linux-arm64"
      sha256 "686e8797a51cc523955fba9dfae53818ab9d4074892347574a2f5a23ab5a97aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-5703bd18/soll-pr-272-linux-x64"
      sha256 "2f2f428a7624dc8ba65e010b5ca852a1db6b6e341b3d293c902bd8e1ee327409"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-272"
  end

  def caveats
    <<~EOS
      Experimental build from PR #272.
      Do not use in production. The binary is installed as
      `soll-pr-272` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-272", "--help"
  end
end
