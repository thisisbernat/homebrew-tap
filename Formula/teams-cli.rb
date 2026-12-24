class TeamsCli < Formula
  desc "Microsoft Teams CLI using Teams web MSAL tokens"
  homepage "https://github.com/thisisbernat/teams-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisbernat/teams-cli/releases/download/v0.2.0/teams-cli-v0.2.0-darwin-arm64.tar.gz"
      sha256 "5cabd4772675794a2fdbf9951bc7484ea75224b655fb1e8b7af3ac7211587466"
    end

    on_intel do
      url "https://github.com/thisisbernat/teams-cli/releases/download/v0.2.0/teams-cli-v0.2.0-darwin-x64.tar.gz"
      sha256 "98616939578180d6272f59d3f2c7b94d14957dffe5c82a61911f665adeb59b3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisbernat/teams-cli/releases/download/v0.2.0/teams-cli-v0.2.0-linux-arm64.tar.gz"
      sha256 "9f0de840366d45b20bb3792dd427ce7ea317279e78ee9240a4c2010eb85a05e4"
    end

    on_intel do
      url "https://github.com/thisisbernat/teams-cli/releases/download/v0.2.0/teams-cli-v0.2.0-linux-x64.tar.gz"
      sha256 "30785126a1fc421e62916685aed791d1106b1cb73f2ee95c8237b949fdd8deb3"
    end
  end

  def install
    bin.install "teams"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
  end
end
