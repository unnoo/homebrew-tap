# Generated from packaged SHA256SUMS; source commit eede9d2d9ceb563bbe9729cacfc9dd1ed714948f.
# The project owner selected Apache-2.0; LICENSE is included in release packages.
class ZsxqBridge < Formula
  desc "Local capability bridge for ZSXQ agents"
  homepage "https://github.com/unnoo/homebrew-tap"
  version "0.1.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.20/zsxq-bridge_v0.1.20_darwin_arm64.tar.gz"
      sha256 "e05973b27d73dc88ff175778d267af8f7ca3d15d69e186307d38ad43a5d6eb0b"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.20/zsxq-bridge_v0.1.20_darwin_amd64.tar.gz"
      sha256 "bfaca79011d186ab23bbd1e4118bdad6b131204c55f4be5cf5e83b2a08e8c4cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.20/zsxq-bridge_v0.1.20_linux_arm64.tar.gz"
      sha256 "7ed6ee4158b6f5ba87c3c9045466742fced93e6601abdaa384e4f73260cb920b"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.20/zsxq-bridge_v0.1.20_linux_amd64.tar.gz"
      sha256 "13d81caa32d2c64be8bf627edf53b0bef79ad452d32927386daccf22e11b707b"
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
    assert_equal "eede9d2d9ceb563bbe9729cacfc9dd1ed714948f", info.fetch("commit")
    assert_equal false, info.fetch("dirty")
    assert_equal "git", info.fetch("provenance")
    assert_match "zsxq-bridge", shell_output("#{bin}/zsxq-bridge --help")
    system bin/"zsxq-bridge", "init", "--data-dir", testpath/"data"
    system bin/"zsxq-bridge", "config", "validate"
    assert_path_exists testpath/"config.json"
  end
end
