class Nulis < Formula
  desc "Modern, colorful file listing tool with nushell-style table format"
  homepage "https://github.com/hugows/nulis"
  url "https://github.com/hugows/nulis/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "527523d73225516d38f6787cac5b5fbc7a534ec982022b88a24535b1d5b5202c"
  license "MIT"
  head "https://github.com/hugows/nulis.git", branch: "main"

  depends_on "zig" => :build

  def install
    # Build the binary
    system "zig", "build-exe", "nulis.zig",
           "-O", "ReleaseFast",
           "-femit-bin=nulis"

    # Install the binary
    bin.install "nulis"
  end

  test do
    # Test that the binary runs and shows help
    assert_match "Usage: nulis", shell_output("#{bin}/nulis --help")
  end
end
