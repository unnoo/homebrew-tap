# Generated from packaged SHA256SUMS; source commit 14dc39f0bf206fda9d988c2463702739ae47f27e.
# The project owner selected Apache-2.0; LICENSE is included in release packages.
class ZsxqBridge < Formula
  desc "Local capability bridge for ZSXQ agents"
  homepage "https://github.com/unnoo/homebrew-tap"
  version "0.1.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.18/zsxq-bridge_v0.1.18_darwin_arm64.tar.gz"
      sha256 "a1047382e0b7426ad16c4fcdb9ee09a91ad387a2dbbae8a40528f37db7fa1126"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.18/zsxq-bridge_v0.1.18_darwin_amd64.tar.gz"
      sha256 "a2bb039168035c644b79e6816c335e73087c3b28151f56ad7fdddacf60468901"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.18/zsxq-bridge_v0.1.18_linux_arm64.tar.gz"
      sha256 "d4a9267756bed80d9b49e0d648654458f4c26c94a86708dd4decea617272b3ae"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.18/zsxq-bridge_v0.1.18_linux_amd64.tar.gz"
      sha256 "ed7aae1e6424f8e9093a15b515ca9f9476270f405a2d4adccb274b2a4875965c"
    end
  end

  def install
    bin.install "zsxq-bridge" => "zsxq-bridge"
  end

  test do
    require "json"
    ENV["AGENT_BRIDGE_CONFIG"] = (testpath/"config.json").to_s
    ENV["HOME"] = testpath.to_s
    ENV["XDG_CONFIG_HOME"] = (testpath/"config").to_s
    info = JSON.parse(shell_output("#{bin}/zsxq-bridge version --json"))
    assert_equal "v#{version}", info.fetch("version")
    assert_equal "production", info.fetch("environment")
    assert_equal "14dc39f0bf206fda9d988c2463702739ae47f27e", info.fetch("commit")
    assert_equal false, info.fetch("dirty")
    assert_equal "git", info.fetch("provenance")
    assert_match "zsxq-bridge", shell_output("#{bin}/zsxq-bridge --help")
    system bin/"zsxq-bridge", "init", "--data-dir", testpath/"data"
    system bin/"zsxq-bridge", "config", "validate"
    assert_path_exists testpath/"config.json"
  end
end
