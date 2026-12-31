# Written by scripts/release.sh in https://github.com/hsousa/montra: change it there.
class Montra < Formula
  desc "Turns an app into store screenshots"
  homepage "https://github.com/hsousa/montra"
  url "https://github.com/hsousa/montra/releases/download/0.14.0/montra-0.14.0-macos-arm64.zip"
  sha256 "6b6e8be31c8406b3508623174529f34c2250835b698841683914fe48bf4d3022"
  # MIT, but not the device frames and the 3D models: see the README.
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    # montra finds its frames and models next to bin.
    prefix.install "bin", "share"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/montra --version").strip
  end
end
