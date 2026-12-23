class Tcli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/tcli"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.7/tcli-v0.1.7-darwin-arm64.tar.gz"
      sha256 "73d8976d08dcaabcddc7eeeddf80c0bc8fe1b4579b3fabb395958a0ac2115c01"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.7/tcli-v0.1.7-darwin-x64.tar.gz"
      sha256 "c4930c2f601bf39ad750c925de69c96bacc4833f6b4841703563efd95474c0b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.7/tcli-v0.1.7-linux-arm64.tar.gz"
      sha256 "a8e65b6f99f4ad5169c2bca27e64939c737a4e1c6c395ff94369f02548bc17d5"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.7/tcli-v0.1.7-linux-x64.tar.gz"
      sha256 "1cd126d10a55e4b66e2451e8545de0cb7f930c53ffc727f11a1f1a26d169d48a"
    end
  end

  def install
    bin.install "tcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tcli --version")
  end
end
