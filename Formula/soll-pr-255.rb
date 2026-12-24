class SollPr255 < Formula
  desc "Soll preview build (PR #255)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.255.a4de7198"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-a4de7198/soll-pr-255-macos-arm64"
    sha256 "9112f37ab806109c430133003ee4fb11a1fc507019eca9e72714dcfbb68894d4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-a4de7198/soll-pr-255-linux-arm64"
      sha256 "434415c679949a72129d456e1ad87d2a9e93bec5422aef6137ab412b819229eb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-a4de7198/soll-pr-255-linux-x64"
      sha256 "10925204dcee12914249d8d59b2e2d218a3e0056c1cccc1cad9d8697bade61b8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-255"
  end

  def caveats
    <<~EOS
      Experimental build from PR #255.
      Do not use in production. The binary is installed as
      `soll-pr-255` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-255", "--help"
  end
end
