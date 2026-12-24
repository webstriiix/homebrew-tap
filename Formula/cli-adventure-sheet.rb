# The release workflow of https://github.com/webstriiix/cli_adventure_sheet
# writes this file, so change it there.
class CliAdventureSheet < Formula
  desc "Terminal character sheets for fifth edition games"
  homepage "https://github.com/webstriiix/cli_adventure_sheet"
  url "https://github.com/webstriiix/cli_adventure_sheet/releases/download/v0.10.1/cli_adventure_sheet-macos-universal.tar.gz"
  version "0.10.1"
  sha256 "e8fbd71702c9de9717a1f47dae063e6603c05530ca558349f901f5132d48cccb"
  license "AGPL-3.0-only"

  depends_on :macos

  def install
    bin.install "cli-adventure-sheet"
    prefix.install "THIRD-PARTY-LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cli-adventure-sheet --version")
  end
end
