# The chessdrive CLI, written by `make cli-release` from devplatform/cli/homebrew/chessdrive.rb.tmpl in
# cem-unuvar/chesslm (W2-19): edit the template there, not this file. Each URL is a binary that release uploaded,
# checked by the SHA-256 in its SHA256SUMS.
class Chessdrive < Formula
  desc "Call the ChessDrive API's Generate, Embed, Search and Engine from a terminal"
  homepage "https://chessdrive.io/docs/cli"
  version "0.8.1"

  on_macos do
    on_arm do
      url "https://api.chessdrive.io/cli/0.8.1/chessdrive_darwin_arm64"
      sha256 "0653b1daa36de9297abff9d38413a3dbb6c1ae54253c8d03072655cc1468c3ea"
    end
    on_intel do
      url "https://api.chessdrive.io/cli/0.8.1/chessdrive_darwin_amd64"
      sha256 "7f2c5eb8cbda38eb6e61a6f84ba797e048ff99dff2736c3373e922c8071e1f30"
    end
  end

  on_linux do
    on_arm do
      url "https://api.chessdrive.io/cli/0.8.1/chessdrive_linux_arm64"
      sha256 "2d90e27ac36f8d49c812d38cdf05030b96c18bd9d4be81d69eac09846fb8e17b"
    end
    on_intel do
      url "https://api.chessdrive.io/cli/0.8.1/chessdrive_linux_amd64"
      sha256 "93494bc77164d501cac281cb05e9b321c39f214033158e3464a410224ff8af97"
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
