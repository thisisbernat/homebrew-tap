class Tcli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/tcli"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.1/tcli-v0.1.1-darwin-arm64.tar.gz"
      sha256 "8318293b9052b110eae6597fd2979b134a02e172dc1483fb6cce48ca097b952d"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.1/tcli-v0.1.1-darwin-x64.tar.gz"
      sha256 "9b99c0670805fcb6f26c1a89641de347de4ce6b17af34f0efcc3e1fa7e1f09fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.1/tcli-v0.1.1-linux-arm64.tar.gz"
      sha256 "a6f782e6dcf0fa34634897ab07f53453a4854cf38bb70538c734bf6ce50e4454"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.1/tcli-v0.1.1-linux-x64.tar.gz"
      sha256 "744224779b545751e1c90fe96fcf5ecd15890bf61b20d179335b6eda4b60fbca"
    end
  end

  def install
    bin.install "tcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tcli --version")
  end
end
