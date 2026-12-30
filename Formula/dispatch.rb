class Dispatch < Formula
  desc "Hub and owner dashboard for a team of Claude Code agents"
  homepage "https://github.com/fkupme/dispatch"
  url "https://github.com/fkupme/dispatch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "75ba6674750bd12b2ab8504a3316b6144eceec6e6342d85286a7d4fc275d4bb3"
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
