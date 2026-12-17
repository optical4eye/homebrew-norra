class Norra < Formula
  desc "Terminal system monitor for Apple Silicon"
  homepage "https://github.com/optical4eye/norra"
  url "https://github.com/optical4eye/norra/releases/download/v0.3.2/norra-v0.3.2-macos-arm64.tar.gz"
  version "0.3.2"
  sha256 "9831d83cb3561a1bd8a9ae61d35be194fc3b903a67c603eaa380a96be73af70a"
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
