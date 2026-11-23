# The chessdrive CLI, written by `make cli-release` from devplatform/cli/homebrew/chessdrive.rb.tmpl in
# cem-unuvar/chesslm (W2-19): edit the template there, not this file. Each URL is a binary that release uploaded,
# checked by the SHA-256 in its SHA256SUMS.
class Chessdrive < Formula
  desc "Call the ChessDrive API's Generate, Embed, Search and Engine from a terminal"
  homepage "https://chessdrive.io/docs/cli"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://api.chessdrive.io/cli/0.8.0/chessdrive_darwin_arm64"
      sha256 "4860530964210a154fab4bc273714645d7dcb37afbabef670d1f1e03c5d67cec"
    end
    on_intel do
      url "https://api.chessdrive.io/cli/0.8.0/chessdrive_darwin_amd64"
      sha256 "bec70f3c425b6a847d0fa19b4c36c7159b7a7f04d7bfab1b33cbbeec9ebe88e8"
    end
  end

  on_linux do
    on_arm do
      url "https://api.chessdrive.io/cli/0.8.0/chessdrive_linux_arm64"
      sha256 "d9245bec10d835e5c884d152569f046b6e9f70e5ec9ab572b6ede147b17160da"
    end
    on_intel do
      url "https://api.chessdrive.io/cli/0.8.0/chessdrive_linux_amd64"
      sha256 "a2f32460aeb0f7ab62f4a8fdd62ef5c0b861bff5608b8fb327627e3ecf4a0561"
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
