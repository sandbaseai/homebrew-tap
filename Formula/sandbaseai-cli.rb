class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 4,500+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.26/sandbaseai-cli-0.3.26.tgz"
  sha256 "fd59b4f40c06a95fc4b2b8e5cd8bc7ef5f12774bce9c1ffd11056f903e57c40c"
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
