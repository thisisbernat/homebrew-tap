class Tcli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/tcli"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.4/tcli-v0.1.4-darwin-arm64.tar.gz"
      sha256 "7414feb38318017e2c073ab61fc97bb33a54a8c845ff4bb7cd4d9259265c7221"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.4/tcli-v0.1.4-darwin-x64.tar.gz"
      sha256 "8e5571be4736d38b5e7252fe0bc8fdd296a7c7b23c1ad47f7a8251a6c2a89098"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.4/tcli-v0.1.4-linux-arm64.tar.gz"
      sha256 "8ddad896df304739b84651c4b629632efdef3863e2ac8ae30afc92faac95749d"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.4/tcli-v0.1.4-linux-x64.tar.gz"
      sha256 "58b834452b9782c6bc24493595c93b5f1b741a642d22e276a733352f68ee61bc"
    end
  end

  def install
    bin.install "tcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tcli --version")
  end
end
