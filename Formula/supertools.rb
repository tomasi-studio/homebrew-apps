class Supertools < Formula
  desc "Supertools CLI"
  homepage "https://github.com/tomasi-studio/supertools"
  version "0.2.0"
  url "https://github.com/tomasi-studio/supertools/releases/download/v#{version}/supertools-#{version}-arm64.tar.gz"
  sha256 "550476bc35b41a48fdcb328ac3e41c485af8d937ca54bea45a935508a9fc564e"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "supertools"
  end

  test do
    assert_predicate bin/"supertools", :executable?
  end
end
