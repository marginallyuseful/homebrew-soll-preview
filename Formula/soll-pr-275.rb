class SollPr275 < Formula
  desc "Soll preview build (PR #275)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.275.4269e8eb"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-4269e8eb/soll-pr-275-macos-arm64"
    sha256 "ecacb5ba8ed76c0d5fbd95455b9840b6e17aba3a6114ad6a270fb720898ecbcd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-4269e8eb/soll-pr-275-linux-arm64"
      sha256 "a205bde8865172f4c8439441590d2e0f4e3eccc5a5914f634e3e692c7686369b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-4269e8eb/soll-pr-275-linux-x64"
      sha256 "b6ec2302f425de3c547711ef6bea93e35bba5b833c95485c454610f93182b6ed"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-275"
  end

  def caveats
    <<~EOS
      Experimental build from PR #275.
      Do not use in production. The binary is installed as
      `soll-pr-275` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-275", "--help"
  end
end
