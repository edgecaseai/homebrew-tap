# The chessdrive CLI, written by `make cli-release` from devplatform/cli/homebrew/chessdrive.rb.tmpl in
# cem-unuvar/chesslm (W2-19): edit the template there, not this file. Each URL is a binary that release uploaded,
# checked by the SHA-256 in its SHA256SUMS.
class Chessdrive < Formula
  desc "Call the ChessDrive API's Generate, Embed, Search and Engine from a terminal"
  homepage "https://chessdrive.io/docs/cli"
  version "0.8.2"

  on_macos do
    on_arm do
      url "https://api.chessdrive.io/cli/0.8.2/chessdrive_darwin_arm64"
      sha256 "b2412aa52691615968da11d6d6db2f48e93e74766ca3fcaf99544437061555bf"
    end
    on_intel do
      url "https://api.chessdrive.io/cli/0.8.2/chessdrive_darwin_amd64"
      sha256 "474af45762bfa31a496e86cd68043f261c10c86e07571bf90d7fc1ba12aed950"
    end
  end

  on_linux do
    on_arm do
      url "https://api.chessdrive.io/cli/0.8.2/chessdrive_linux_arm64"
      sha256 "47aba683146df988f39fc23a65284834b5d7d9139c2b7df1009e3579f513d9e3"
    end
    on_intel do
      url "https://api.chessdrive.io/cli/0.8.2/chessdrive_linux_amd64"
      sha256 "4ad8efeca35fd43989be5cea031ba6c120a0dd4d8dbb2733ed5524d15feffbe0"
    end
  end

  def install
    # The download is the bare binary, named after its platform.
    bin.install Dir["chessdrive_*"].first => "chessdrive"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chessdrive version")
  end
end
