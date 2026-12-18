class Tcli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/tcli"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.5/tcli-v0.1.5-darwin-arm64.tar.gz"
      sha256 "4bc690384c32fc2de82d82c48d699399f2096dbfd7afc2897b3ad7e65de1c015"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.5/tcli-v0.1.5-darwin-x64.tar.gz"
      sha256 "7ed2d08d85e26ae063c24b97152dd000da245bc31080363da2c7546bb86cbf83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.5/tcli-v0.1.5-linux-arm64.tar.gz"
      sha256 "7433da46d5be3336cbcbf743100b230ba3d462bbedb7b0f5e4ee27fd2ff3662e"
    end

    on_intel do
      url "https://github.com/thisisbernat/tcli/releases/download/v0.1.5/tcli-v0.1.5-linux-x64.tar.gz"
      sha256 "123ece2c6aa1ac528aa6bff8be422d2e047f39fa6fd0d97ae4981feefc3c4532"
    end
  end

  def install
    bin.install "tcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tcli --version")
  end
end
