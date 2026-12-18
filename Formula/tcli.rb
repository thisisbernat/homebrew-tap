class Tcli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/tcli"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.6/tcli-v0.1.6-darwin-arm64.tar.gz"
      sha256 "b44fb63664643bca0cff448c7691dddab1ad8142da04d3574449b53aea0c4bc8"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.6/tcli-v0.1.6-darwin-x64.tar.gz"
      sha256 "a311bb35a82a7dee43fd8a0c7aed6355952a541ff7d7630f95892dbe0c72f966"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.6/tcli-v0.1.6-linux-arm64.tar.gz"
      sha256 "bb22bf2aa246012950d7936d3ee0d7832d3afbe4f6a87c75ab9a213b3bd60840"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.6/tcli-v0.1.6-linux-x64.tar.gz"
      sha256 "c417eff4cf8408a125e7d2c0bbfabc0e55d3277d54c017391ce72589a3f953f1"
    end
  end

  def install
    bin.install "tcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tcli --version")
  end
end
