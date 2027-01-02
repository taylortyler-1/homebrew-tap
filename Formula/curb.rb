class Curb < Formula
  desc "Go CLI that enforces architecture boundaries for AI coding agents and CI"
  homepage "https://github.com/taylortyler-1/curb"
  url "https://github.com/taylortyler-1/curb/archive/refs/tags/v0.1.6.tar.gz"
  sha256 "da1e1952a62166a8e29b8acfbb10ef14ae53b6ea3de4341903eac12c931f734f"
  license "MIT"

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: :goreleaser)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/curb version")
  end
end
