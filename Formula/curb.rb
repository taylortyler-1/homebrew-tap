class Curb < Formula
  desc "Go CLI that enforces architecture boundaries for AI coding agents and CI"
  homepage "https://github.com/taylortyler-1/curb"
  url "https://github.com/taylortyler-1/curb/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "ca0e9d778f90bbd3ed20f3d9fbb7021d84be76e43d86216083fb72150acdb3ea"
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
