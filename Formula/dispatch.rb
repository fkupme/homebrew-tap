class Dispatch < Formula
  desc "Hub and owner dashboard for a team of Claude Code agents"
  homepage "https://github.com/fkupme/dispatch"
  url "https://github.com/fkupme/dispatch/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "56178088e56f39d2c29775ec0829e8c82ab3cf6aad97067045a5f45c74bc62c4"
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
