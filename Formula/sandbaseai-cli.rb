class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 3,900+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.18/sandbaseai-cli-0.3.18.tgz"
  sha256 "1888a90c3057175ba783841072ff4ad3df9b820224a2f793b220773165475025"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    output = shell_output("#{bin}/sandbase catalog --json")
    assert_match '"schemaVersion": 1', output
    assert_equal 26, output.scan('"id":').length
    assert_match "minimax-code", output
  end
end
