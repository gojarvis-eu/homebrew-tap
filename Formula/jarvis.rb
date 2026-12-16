class Jarvis < Formula
  desc "Command-line client for Jarvis: from a Jira ticket to a pull request"
  homepage "https://gojarvis.eu"
  url "https://github.com/gojarvis-eu/homebrew-tap/releases/download/v0.51.0/jarvis-0.51.0.tar.gz"
  sha256 "4ae48b1a7359626965831c8f367e85380ff3010818d02a634b2fd1bb27bae9dd"
  license "MIT"

  depends_on "node" # the command needs Node 22 or later and nothing else

  def install
    libexec.install "jarvis.mjs"
    chmod 0755, libexec/"jarvis.mjs"
    # Runs with Homebrew's own Node, and tells the command who installed it (jarvis update).
    (bin/"jarvis").write_env_script libexec/"jarvis.mjs",
      PATH:                "#{formula_opt_bin("node")}:$PATH",
      JARVIS_INSTALLED_BY: "homebrew"
    # Tab completion for bash and zsh, written by the command itself.
    generate_completions_from_executable(bin/"jarvis", "completion", shells: [:bash, :zsh])
  end

  def caveats
    <<~EOS
      To create your company, or sign in to it, and set it up:
        jarvis start
    EOS
  end

  test do
    assert_match "jarvis — take a ticket", shell_output("#{bin}/jarvis help")
    assert_equal version.to_s, shell_output("#{bin}/jarvis --version").strip
  end
end
