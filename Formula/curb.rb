class Curb < Formula
  desc "Go CLI that enforces architecture boundaries for AI coding agents and CI"
  homepage "https://github.com/taylortyler-1/curb"
  url "https://github.com/taylortyler-1/curb/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "387a6ed581e7884c7b71a4ab8a888f62fa986b11637c8d7223369aa3337fd67e"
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
