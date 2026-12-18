class Norra < Formula
  desc "Terminal system monitor for Apple Silicon"
  homepage "https://github.com/optical4eye/norra"
  url "https://github.com/optical4eye/norra/releases/download/v0.3.3/norra-v0.3.3-macos-arm64.tar.gz"
  version "0.3.3"
  sha256 "addc08a33fc835be573f07e971fd90704727bd08e1014652333a7386c343bac1"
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
