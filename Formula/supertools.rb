class Supertools < Formula
  desc "Supertools CLI"
  homepage "https://github.com/tomasi-studio/supertools"
  version "0.1.0"
  url "https://github.com/tomasi-studio/supertools/releases/download/v#{version}/supertools-#{version}-arm64.tar.gz"
  sha256 "092bda1f2180debe611a72ae608244575e4cba406a1990b213e8564241ef2035"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "supertools"
  end

  test do
    assert_predicate bin/"supertools", :executable?
  end
end
