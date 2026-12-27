class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 4,500+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.24/sandbaseai-cli-0.3.24.tgz"
  sha256 "e08b0ca994d905639c03cfddfa0ea54610375a5fd833732bedaf31a3505a0a95"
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
