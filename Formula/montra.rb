# Written by scripts/release.sh in https://github.com/hsousa/montra: change it there.
class Montra < Formula
  desc "Turns an app into store screenshots"
  homepage "https://github.com/hsousa/montra"
  url "https://github.com/hsousa/montra/releases/download/0.15.0/montra-0.15.0-macos-arm64.zip"
  sha256 "4b1a18c34ea292612abfc7416d81d403b45a47b7b0146e4f601d5461f65f3b2e"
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
