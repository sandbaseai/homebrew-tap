class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 8,500+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.54/sandbaseai-cli-0.3.54.tgz"
  sha256 "d928d44ffc4141ff38be8c7c8a69d22816e5cc5fb339d9b61d64b3549189c8c1"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    output = shell_output("#{bin}/sandbase catalog --json")
    assert_match '"schemaVersion": 1', output
    assert_equal 27, output.scan('"id":').length
    assert_match "minimax-code", output
    assert_match "rovo", output
    assert_match "sandbase connect --client codex", shell_output("#{bin}/sandbase catalog --client codex")
  end
end
