class Supertools < Formula
  desc "Supertools CLI"
  homepage "https://github.com/tomasi-studio/supertools"
  version "0.1.1"
  url "https://github.com/tomasi-studio/supertools/releases/download/v#{version}/supertools-#{version}-arm64.tar.gz"
  sha256 "e1c8cfac67923d9a035f505154a8b9c3b2a079e3930d4a26b5fa1a114309ebf5"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "supertools"
  end

  test do
    assert_predicate bin/"supertools", :executable?
  end
end
