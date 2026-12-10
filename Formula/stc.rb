require "language/node"

class Stc < Formula
  include Language::Node::Shebang

  # CI probe, do not merge.
  desc "Command-line client for Smartphone Test Farm"
  homepage "https://github.com/DeviceFarmer/stc"
  url "https://registry.npmjs.org/@devicefarmer/stc/-/stc-0.1.0.tgz"
  sha256 "1ce313396c5bc6999f5225d69582a23421beb0f0c651a010817d5cffd0980312"
  license "Apache-2.0"

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    executable = libexec/"bin/stc"
    rewrite_shebang detected_node_shebang, executable.realpath
    bin.install_symlink executable
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/stc --version").strip
    assert_match "--server", shell_output("#{bin}/stc auth login --help")
    assert_match "stc adb list", shell_output("#{bin}/stc adb list --help")
  end
end
