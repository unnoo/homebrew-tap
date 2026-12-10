# Generated from packaged SHA256SUMS; source commit 83bf1bf7e7064ca2db40b681e85f74af718792b5.
# The project owner selected Apache-2.0; LICENSE is included in release packages.
class ZsxqBridgeDev < Formula
  desc "Local capability bridge for ZSXQ agents"
  homepage "https://github.com/unnoo/homebrew-tap"
  version "0.1.14-dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.14-dev/zsxq-bridge_v0.1.14-dev_darwin_arm64.tar.gz"
      sha256 "cc50448f6566b9eb9d7f43b0f93ef5944f718ee9bd2336ff29c36240707a0637"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.14-dev/zsxq-bridge_v0.1.14-dev_darwin_amd64.tar.gz"
      sha256 "c99c013c0d3da5dd7e766b4d16dcae633fe004649e2b0bb81f380efd2ea084b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.14-dev/zsxq-bridge_v0.1.14-dev_linux_arm64.tar.gz"
      sha256 "e2e711b96b9db9a6dedee6426187bf1d703b955eee0f8d900acb9a9bf4e4df49"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.14-dev/zsxq-bridge_v0.1.14-dev_linux_amd64.tar.gz"
      sha256 "1d8afe1f088053c02a8eac6dab87493c92d6de3b041ec1658a7a9e64b4b2dece"
    end
  end

  def install
    bin.install "zsxq-bridge" => "zsxq-bridge-dev"
  end

  test do
    require "json"
    ENV["AGENT_BRIDGE_CONFIG"] = (testpath/"config.json").to_s
    ENV["HOME"] = testpath.to_s
    ENV["XDG_CONFIG_HOME"] = (testpath/"config").to_s
    info = JSON.parse(shell_output("#{bin}/zsxq-bridge-dev version --json"))
    assert_equal "v#{version}", info.fetch("version")
    assert_equal "test", info.fetch("environment")
    assert_equal "83bf1bf7e7064ca2db40b681e85f74af718792b5", info.fetch("commit")
    assert_equal false, info.fetch("dirty")
    assert_equal "git", info.fetch("provenance")
    assert_match "zsxq-bridge", shell_output("#{bin}/zsxq-bridge-dev --help")
    system bin/"zsxq-bridge-dev", "init", "--data-dir", testpath/"data"
    system bin/"zsxq-bridge-dev", "config", "validate"
    assert_path_exists testpath/"config.json"
  end
end
