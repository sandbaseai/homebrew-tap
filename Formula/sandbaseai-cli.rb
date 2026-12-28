class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 5,200+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.30/sandbaseai-cli-0.3.30.tgz"
  sha256 "18ca7e05e9252881a97422c863a41d79a7203d2391c75a516a59cb4b213085f1"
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
