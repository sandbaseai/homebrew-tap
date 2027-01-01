class SandbaseaiCli < Formula
  desc "CLI and MCP bridge for 8,500+ AI models and APIs"
  homepage "https://sandbaseai.github.io/cli/"
  url "https://github.com/sandbaseai/cli/releases/download/v0.3.48/sandbaseai-cli-0.3.48.tgz"
  sha256 "e5a263d45aadd4694a9b6030244a4179f8c401966288a12e4ee73d9e002fcdf5"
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
