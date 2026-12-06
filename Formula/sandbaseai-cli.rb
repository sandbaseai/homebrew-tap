class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 2,900+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.12/sandbaseai-cli-0.3.12.tgz"
  sha256 "9819f889bb3ffb14c248bccba6d1cd4db1e4969b87e359df6e49c14344986bae"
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
