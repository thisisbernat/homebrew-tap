class Tcli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/tcli"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.2/tcli-v0.1.2-darwin-arm64.tar.gz"
      sha256 "541362b0d599c27f99f517c89be2fa35cfe10e09dd64ceb205befc5630cfc6fd"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.2/tcli-v0.1.2-darwin-x64.tar.gz"
      sha256 "d336eebcb50c71d376d702feecec4f4846a5b3c8f7aadf809e992e51676cc94d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.2/tcli-v0.1.2-linux-arm64.tar.gz"
      sha256 "9016b22a54088c42ca6162cd4682c807e7fb1d3b69831ce769c77a63379b64ee"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.2/tcli-v0.1.2-linux-x64.tar.gz"
      sha256 "08a5feb4696a2b6291d98f4bfe0a60757180757e90a895d82aacd0c760a13c69"
    end
  end

  def install
    bin.install "tcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tcli --version")
  end
end
