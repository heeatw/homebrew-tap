class Cft < Formula
  desc "Chrome for Testing per project: one browser, a profile and DevTools port each"
  homepage "https://github.com/heeatw/cft"
  url "https://github.com/heeatw/cft/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "4a71c857a5c6e324846a8644a69969edf47ea390e4c908344aa673e5f7f9b01b"
  license "MIT"
  head "https://github.com/heeatw/cft.git", branch: "main"

  # `cft install` downloads the browser with Google's @puppeteer/browsers via npx.
  depends_on "node"

  def install
    bin.install "bin/cft"
    doc.install "docs/AGENTS.md", "README.md", "CHANGELOG.md"
  end

  def caveats
    <<~EOS
      Download the browser once (into ~/.chrome-for-testing):
        cft install
    EOS
  end

  test do
    assert_match "cft #{version}", shell_output("#{bin}/cft --version")
    assert_match "cft install", shell_output("#{bin}/cft help")
  end
end
