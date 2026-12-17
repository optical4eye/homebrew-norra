class Norra < Formula
  desc "Terminal system monitor for Apple Silicon"
  homepage "https://github.com/optical4eye/norra"
  url "https://github.com/optical4eye/norra/releases/download/v0.3.0/norra-v0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "7f1f015e01802595efaeb1859e530cf01f62b02cb3c9145e215dd0f3abef8f90"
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
