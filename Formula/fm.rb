class Fm < Formula
  desc "Command-line interface for Fastmail"
  homepage "https://github.com/MarkAtwood/fastmail-cli"
  url "https://github.com/MarkAtwood/fastmail-cli/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "73080f23de759308cb119a63063f83480583f6758b3a9b1ad1f862da3a0f3187"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/fm"
  end

  test do
    assert_match "fm version", shell_output("#{bin}/fm version")
  end
end
