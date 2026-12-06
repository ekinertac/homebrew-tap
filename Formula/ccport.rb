# Homebrew formula for ccport: single-file Python script, zero external
# dependencies (stdlib only). Installs ccport.py to bin as `ccport`.
class Ccport < Formula
  desc "Continue a Claude Code session in pi or opencode"
  homepage "https://github.com/ekinertac/ccport"
  url "https://github.com/ekinertac/ccport/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "09c5620d45f080f9027fa81879249675607d567f3df8fae0d19002657d3a833b"
  license "MIT"

  depends_on "python@3.13"

  def install
    bin.install "ccport.py" => "ccport"
  end

  test do
    assert_match "ccport #{version}", shell_output("#{bin}/ccport --version")
    assert_match "usage", shell_output("#{bin}/ccport --help")
  end
end
