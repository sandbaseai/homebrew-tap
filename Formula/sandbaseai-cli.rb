class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 2,900+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.14/sandbaseai-cli-0.3.14.tgz"
  sha256 "7f12f33552e03c1d66b27276273599e51abc18e8c0739d0b7648116c48fb933b"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    output = shell_output("#{bin}/sandbase catalog --json")
    assert_match '"schemaVersion": 1', output
    assert_equal 25, output.scan('"id":').length
  end
end
