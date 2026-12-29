# typed: false
# frozen_string_literal: true

class Bloodtable < Formula
  desc "Instant local CSV, SQLite, Arrow, and Parquet viewer, CLI, and MCP server"
  homepage "https://github.com/mneves75/bloodtable"
  url "https://github.com/mneves75/bloodtable/releases/download/v0.2.0/bloodtable-0.2.0-macos-arm64.tar.gz"
  sha256 "13630769a540c2b9239e8af1ed0cec261910f2d7e1f5ade47af42046943b9312"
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
