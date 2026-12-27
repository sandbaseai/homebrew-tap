class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 3,900+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.17/sandbaseai-cli-0.3.17.tgz"
  sha256 "c80b644dc07885d1b4f14e5297b1bd1a820c52129a307e99c828a9bd3019bfef"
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
