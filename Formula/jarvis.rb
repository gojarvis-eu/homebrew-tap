class Jarvis < Formula
  desc "Command-line client for Jarvis: from a Jira ticket to a pull request"
  homepage "https://gojarvis.eu"
  url "https://github.com/gojarvis-eu/homebrew-tap/releases/download/v0.15.0/jarvis-0.15.0.tar.gz"
  sha256 "c42d8484e5f6145ed86798f2dfb18d2c2bcf0dbbfac0f7da72f33e67a9c9f735"
  license "MIT"

  depends_on "node" # the command needs Node 22 or later and nothing else

  def install
    libexec.install "jarvis.mjs"
    chmod 0755, libexec/"jarvis.mjs"
    # Runs with Homebrew's own Node, and tells the command who installed it (jarvis update).
    (bin/"jarvis").write_env_script libexec/"jarvis.mjs",
      PATH:                "#{formula_opt_bin("node")}:$PATH",
      JARVIS_INSTALLED_BY: "homebrew"
  end

  test do
    assert_match "jarvis — take a ticket", shell_output("#{bin}/jarvis help")
    assert_equal version.to_s, shell_output("#{bin}/jarvis --version").strip
  end
end
