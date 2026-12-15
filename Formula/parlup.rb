class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.7/parlup-darwin-arm64"
      sha256 "e265d518264155560b9d59a409ca5f71f1f99bdb69c4670f9127f0a50979b29a"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.7/parlup-darwin-amd64"
      sha256 "ab86eebf47c1eae3b2139b180c1528da2c44f37a1385064469afcd7bc891fa9a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.7/parlup-linux-arm64"
      sha256 "d0b76362eaf1583349f5f5a5b50d5b7e94f87daf1704a9eac3d95371ca174fed"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.7/parlup-linux-amd64"
      sha256 "4a9fbe77fd56668ceb1fdfc109ca0572e32c16ee6bb20997df9663f3b7566e74"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
