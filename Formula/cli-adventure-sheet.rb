# The release workflow of https://github.com/webstriiix/cli_adventure_sheet
# writes this file, so change it there.
class CliAdventureSheet < Formula
  desc "Terminal character sheets for fifth edition games"
  homepage "https://github.com/webstriiix/cli_adventure_sheet"
  url "https://github.com/webstriiix/cli_adventure_sheet/releases/download/v0.16.0/cli_adventure_sheet-macos-universal.tar.gz"
  version "0.16.0"
  sha256 "b45e5e4322eea0c6e48bed1188aa04298c4b737623e0abc97fca4bb5f28b1821"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos

  def install
    bin.install "cli-adventure-sheet"
    prefix.install "LICENSE-MIT", "LICENSE-APACHE", "THIRD-PARTY-LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cli-adventure-sheet --version")
  end
end
