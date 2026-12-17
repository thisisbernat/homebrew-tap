class Tcli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/tcli"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.3/tcli-v0.1.3-darwin-arm64.tar.gz"
      sha256 "651e2fdbce3df49e9db19e612621917484342c3b0249ef6859f7f8266c54fd41"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.3/tcli-v0.1.3-darwin-x64.tar.gz"
      sha256 "2da56d92e49b116cec791ed74f2d2d6645817ee3f65e4c74ff5f19fc0b65cd6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.3/tcli-v0.1.3-linux-arm64.tar.gz"
      sha256 "c77a1084226bb823232d29776824ac0df5c1e26b0fbca6e8a4f7989c75851ffc"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.3/tcli-v0.1.3-linux-x64.tar.gz"
      sha256 "e4e954809233847d31c640a552ea32557370d1f43edb74c684f99bb133d9e30e"
    end
  end

  def install
    bin.install "tcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tcli --version")
  end
end
