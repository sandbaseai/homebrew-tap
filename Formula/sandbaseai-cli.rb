class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 4,500+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.23/sandbaseai-cli-0.3.23.tgz"
  sha256 "2f594ca949dc1b23003cb79d755909b21e3f23ec129e0a0d76e3e7729822d816"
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
