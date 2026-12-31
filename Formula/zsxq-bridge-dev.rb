# Generated from packaged SHA256SUMS; source commit 33c93d8dac5e03bb2144d39b55ff4b145e23d195.
# The project owner selected Apache-2.0; LICENSE is included in release packages.
class ZsxqBridgeDev < Formula
  desc "Local capability bridge for ZSXQ agents"
  homepage "https://github.com/unnoo/homebrew-tap"
  version "0.1.19-dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.19-dev/zsxq-bridge_v0.1.19-dev_darwin_arm64.tar.gz"
      sha256 "8d4a7d15f527bbabf3b2b8653f10ba50d8c267b2716034bca11178a95f3b31fc"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.19-dev/zsxq-bridge_v0.1.19-dev_darwin_amd64.tar.gz"
      sha256 "d86cc54e9e467321a1516781d5b516284b4f12397060169ed3be7f30d929c986"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.19-dev/zsxq-bridge_v0.1.19-dev_linux_arm64.tar.gz"
      sha256 "49d1b0ae64095c55e5c7bcf66041a7c3f21f71e2a340eaac5b69c648d5d922d0"
    end
    on_intel do
      url "https://github.com/unnoo/homebrew-tap/releases/download/zsxq-bridge-v0.1.19-dev/zsxq-bridge_v0.1.19-dev_linux_amd64.tar.gz"
      sha256 "2d28b6232f25bfa948f29a926f9b22a8c8c2db795c417b3b598f83c4752d4cb4"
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
    assert_equal "33c93d8dac5e03bb2144d39b55ff4b145e23d195", info.fetch("commit")
    assert_equal false, info.fetch("dirty")
    assert_equal "git", info.fetch("provenance")
    assert_match "zsxq-bridge", shell_output("#{bin}/zsxq-bridge-dev --help")
    system bin/"zsxq-bridge-dev", "init", "--data-dir", testpath/"data"
    system bin/"zsxq-bridge-dev", "config", "validate"
    assert_path_exists testpath/"config.json"
  end
end
