# Generated from packaged SHA256SUMS; source commit 39469bcae3c6246ac10b3c7baaf913fc9981ffa4.
# The project owner selected Apache-2.0; LICENSE is included in release packages.
class ZsxqBridgeDev < Formula
  desc "Local capability bridge for ZSXQ agents"
  homepage "https://github.com/unnoo/homebrew-tap"
  version "0.1.15-dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.15-dev/zsxq-bridge_v0.1.15-dev_darwin_arm64.tar.gz"
      sha256 "83969aa5a75e47ab4ebe73fea24be4ecf1bd1e8bc02cbbcd5ba4602c13623adf"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.15-dev/zsxq-bridge_v0.1.15-dev_darwin_amd64.tar.gz"
      sha256 "119d089f5bad5992405db5a6cd9efcb6929212475d8b146906ce34d6993e24b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.15-dev/zsxq-bridge_v0.1.15-dev_linux_arm64.tar.gz"
      sha256 "12ca07c3205e8544f90650439bcee19b64fe56c896629c6b3f143571788bf2e4"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.15-dev/zsxq-bridge_v0.1.15-dev_linux_amd64.tar.gz"
      sha256 "52d7158cdf37dcb35488146331efed432d3b7c9b5cf0542a4953eefa37f8033b"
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
    assert_equal "39469bcae3c6246ac10b3c7baaf913fc9981ffa4", info.fetch("commit")
    assert_equal false, info.fetch("dirty")
    assert_equal "git", info.fetch("provenance")
    assert_match "zsxq-bridge", shell_output("#{bin}/zsxq-bridge-dev --help")
    system bin/"zsxq-bridge-dev", "init", "--data-dir", testpath/"data"
    system bin/"zsxq-bridge-dev", "config", "validate"
    assert_path_exists testpath/"config.json"
  end
end
