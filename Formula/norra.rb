class Norra < Formula
  desc "Terminal system monitor for Apple Silicon"
  homepage "https://github.com/optical4eye/norra"
  url "https://github.com/optical4eye/norra/releases/download/v0.3.4/norra-v0.3.4-macos-arm64.tar.gz"
  version "0.3.4"
  sha256 "672969020360bdc013f117c43be6d46b171b0fbdfef04ae22a56db4cce80191a"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    bin.install "norra"
    pkgshare.install "LICENSE", "macmon-LICENSE"
  end

  test do
    assert_equal "norra #{version}", shell_output("#{bin}/norra --version").strip
  end
end
