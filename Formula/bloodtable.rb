# typed: false
# frozen_string_literal: true

class Bloodtable < Formula
  desc "Instant local CSV, SQLite, Arrow, and Parquet viewer, CLI, and MCP server"
  homepage "https://github.com/mneves75/bloodtable"
  url "https://github.com/mneves75/bloodtable/releases/download/v0.1.0/bloodtable-0.1.0-macos-arm64.tar.gz"
  sha256 "faffe724c2abd90a81160d48cb83ec83098fcf00c472d40c852248aca968af19"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bloodtable"
  end

  test do
    assert_match "bloodtable", shell_output("#{bin}/bloodtable --help")
    (testpath/"sample.csv").write("id,name\n1,alice\n2,bob\n")
    output = shell_output("#{bin}/bloodtable info #{testpath}/sample.csv --format json")
    assert_match "\"row_count\":2", output
  end
end
