class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 2,900+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.13/sandbaseai-cli-0.3.13.tgz"
  sha256 "3f6ab8ff585cfbb1947348e8ebf0088cd56733de6ed9a8175aa33e2bb8c71d6c"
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
