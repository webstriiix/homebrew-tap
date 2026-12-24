# The release workflow of https://github.com/webstriiix/cli_adventure_sheet
# writes this file, so change it there.
class CliAdventureSheet < Formula
  desc "Terminal character sheets for fifth edition games"
  homepage "https://github.com/webstriiix/cli_adventure_sheet"
  url "https://github.com/webstriiix/cli_adventure_sheet/releases/download/v0.10.0/cli_adventure_sheet-macos-universal.tar.gz"
  version "0.10.0"
  sha256 "8784a839cda7c720cf267890fe3844d07273a1569413e32303c3b23542b4e82d"
  license "AGPL-3.0-only"

  depends_on :macos

  def install
    bin.install "cli_adventure_sheet"
    bin.install_symlink "cli_adventure_sheet" => "cli-adventure-sheet"
    prefix.install "THIRD-PARTY-LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cli-adventure-sheet --version")
  end
end
