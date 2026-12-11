# Generated from packaged SHA256SUMS; source commit d865780ad063d1d51d96de89260655081460e362.
# The project owner selected Apache-2.0; LICENSE is included in release packages.
class ZsxqBridgeDev < Formula
  desc "Local capability bridge for ZSXQ agents"
  homepage "https://github.com/unnoo/homebrew-tap"
  version "0.1.16-dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.16-dev/zsxq-bridge_v0.1.16-dev_darwin_arm64.tar.gz"
      sha256 "2241b7cd1dc5991b28f172df917ae17b4174525e19a030fb9fa2f4083007e9d1"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.16-dev/zsxq-bridge_v0.1.16-dev_darwin_amd64.tar.gz"
      sha256 "8a4f93be28899d5b6ccd957dcab56b25e28ee832b1730d2bfb8d3209c3b3844c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.16-dev/zsxq-bridge_v0.1.16-dev_linux_arm64.tar.gz"
      sha256 "3486154c2d812e7066c76a5c6c4ee02a5a9fea8878eba99ab368af418b3b28c7"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.16-dev/zsxq-bridge_v0.1.16-dev_linux_amd64.tar.gz"
      sha256 "05463c08af5d7dd2769943432e0f2131fcce5b1c161e393fd3d288d9548d315c"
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
    assert_equal "d865780ad063d1d51d96de89260655081460e362", info.fetch("commit")
    assert_equal false, info.fetch("dirty")
    assert_equal "git", info.fetch("provenance")
    assert_match "zsxq-bridge", shell_output("#{bin}/zsxq-bridge-dev --help")
    system bin/"zsxq-bridge-dev", "init", "--data-dir", testpath/"data"
    system bin/"zsxq-bridge-dev", "config", "validate"
    assert_path_exists testpath/"config.json"
  end
end
