class Norra < Formula
  desc "Terminal system monitor for Apple Silicon"
  homepage "https://github.com/optical4eye/norra"
  url "https://github.com/optical4eye/norra/releases/download/v0.3.1/norra-v0.3.1-macos-arm64.tar.gz"
  version "0.3.1"
  sha256 "af43a4baf1c835ab750a7495c46b89a4496388ee66537d3df07fb5b45e91777c"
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
