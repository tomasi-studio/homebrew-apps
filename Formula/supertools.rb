class Supertools < Formula
  desc "Supertools CLI"
  homepage "https://github.com/tomasi-studio/supertools"
  version "0.1.0"
  url "https://github.com/tomasi-studio/supertools/releases/download/v#{version}/supertools-#{version}-arm64.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "supertools"
  end

  test do
    assert_predicate bin/"supertools", :executable?
  end
end
