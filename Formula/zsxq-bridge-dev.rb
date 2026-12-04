# Generated from packaged SHA256SUMS; source commit ce7971bec882fda48c3e0a390b1b6557c692e3d6.
# The project owner selected Apache-2.0; LICENSE is included in release packages.
class ZsxqBridgeDev < Formula
  desc "Local capability bridge for ZSXQ agents"
  homepage "https://github.com/unnoo/homebrew-tap"
  version "0.1.13-dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.13-dev/zsxq-bridge_v0.1.13-dev_darwin_arm64.tar.gz"
      sha256 "7e38c8f1bca90e8055cfb704d7dc306ede4863f7d145f635bf518ce1bf75e353"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.13-dev/zsxq-bridge_v0.1.13-dev_darwin_amd64.tar.gz"
      sha256 "07dbf776f6b6a7bd32eccffef0cda3d2f2847ab79b5aa608efa46a0e32546d34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.13-dev/zsxq-bridge_v0.1.13-dev_linux_arm64.tar.gz"
      sha256 "4661372ab4c8b3b697f168ce5193d5153cd1107c6267ec8feb64757c50007ee8"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.13-dev/zsxq-bridge_v0.1.13-dev_linux_amd64.tar.gz"
      sha256 "74c364d02db35cdba719e45e1ea2d9fec9b351ab7a7f3c8dd0ac85e57ea54d1f"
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
    assert_equal "ce7971bec882fda48c3e0a390b1b6557c692e3d6", info.fetch("commit")
    assert_equal false, info.fetch("dirty")
    assert_equal "git", info.fetch("provenance")
    assert_match "zsxq-bridge", shell_output("#{bin}/zsxq-bridge-dev --help")
    system bin/"zsxq-bridge-dev", "init", "--data-dir", testpath/"data"
    system bin/"zsxq-bridge-dev", "config", "validate"
    assert_path_exists testpath/"config.json"
  end
end
