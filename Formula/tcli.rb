class Tcli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/tcli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.0/tcli-v0.1.0-darwin-arm64.tar.gz"
      sha256 "da09d2b82daceb884870afbf512f4f1dd61b9831e52894adc17202648803a1e8"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.0/tcli-v0.1.0-darwin-x64.tar.gz"
      sha256 "98804d0a1c9a0fec7b0b09dddd1a7600f3f8daa1aba485d811e1000080a95977"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.0/tcli-v0.1.0-linux-arm64.tar.gz"
      sha256 "c9d07c87f2f137b8c65e7888a4fa05fe86b1c0160a6f08de79839987fc569bc6"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.0/tcli-v0.1.0-linux-x64.tar.gz"
      sha256 "4c3d8761b453f75df83fcdf6342e875a26ec2b669badeaaafd178637c623f61f"
    end
  end

  def install
    bin.install "tcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tcli --version")
  end
end
