# Generated from packaged SHA256SUMS; source commit 4d5906591132d7e83c46074ba560c75533cc5f43.
# The project owner selected Apache-2.0; LICENSE is included in release packages.
class ZsxqBridgeDev < Formula
  desc "Local capability bridge for ZSXQ agents"
  homepage "https://github.com/unnoo/homebrew-tap"
  version "0.1.17-dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.17-dev/zsxq-bridge_v0.1.17-dev_darwin_arm64.tar.gz"
      sha256 "7b2b8ed7548fbe093f392004d38ac8fce6aae2583cd9b6a155c984fc7acc895e"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.17-dev/zsxq-bridge_v0.1.17-dev_darwin_amd64.tar.gz"
      sha256 "a07d80900f26515b6ba77e372fb067e6aeb7a1176b55fb45b43c2b693ece4dc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.17-dev/zsxq-bridge_v0.1.17-dev_linux_arm64.tar.gz"
      sha256 "ba44561a8b439fc639085545bf9155cc2b1ee24413f159e64742afc6dad175f3"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.17-dev/zsxq-bridge_v0.1.17-dev_linux_amd64.tar.gz"
      sha256 "2b386343f69b0ab7f7001f06660b2ca6cae465364ba0c394bd066645efba0c40"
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
    assert_equal "4d5906591132d7e83c46074ba560c75533cc5f43", info.fetch("commit")
    assert_equal false, info.fetch("dirty")
    assert_equal "git", info.fetch("provenance")
    assert_match "zsxq-bridge", shell_output("#{bin}/zsxq-bridge-dev --help")
    system bin/"zsxq-bridge-dev", "init", "--data-dir", testpath/"data"
    system bin/"zsxq-bridge-dev", "config", "validate"
    assert_path_exists testpath/"config.json"
  end
end
