class SollPr200 < Formula
  desc "Soll preview build (PR #200)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.200.b1aa3f02"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-b1aa3f02/soll-pr-200-macos-arm64"
    sha256 "abf89ffbac9d327aae8ab39cf99263be99994f670d55407341b45199b4320667"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-b1aa3f02/soll-pr-200-linux-arm64"
      sha256 "62021d8e22e09921e26e7e595b5a15e57fda9440ac226b1078ae9dea4d391e9b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-b1aa3f02/soll-pr-200-linux-x64"
      sha256 "66d3cc3a98d3e26b4c56e8b839ee1cbd1d25ef0970d547917daaccdbbdeddce0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-200"
  end

  def caveats
    <<~EOS
      Experimental build from PR #200.
      Do not use in production. The binary is installed as
      `soll-pr-200` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-200", "--help"
  end
end
