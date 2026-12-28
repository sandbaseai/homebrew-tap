class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 4,500+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.25/sandbaseai-cli-0.3.25.tgz"
  sha256 "e1a3fe481488b4575d7809077f941cb295abfe143dc76fc3281c5c89fbc1b763"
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
