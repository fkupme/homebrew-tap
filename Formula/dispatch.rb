class Dispatch < Formula
  desc "Hub and owner dashboard for a team of Claude Code agents"
  homepage "https://github.com/fkupme/dispatch"
  url "https://github.com/fkupme/dispatch/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "9786f4d02bab9835c3875700a01beb52e4568f9d713a3a00cba962dc5f5aec7c"
  license "Apache-2.0"

  uses_from_macos "python"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/dispatch"
  end

  def caveats
    <<~EOS
      The hub runs in Docker. Start it with:
        dispatch up
      Then connect a project from its folder:
        dispatch init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dispatch version")
  end
end
