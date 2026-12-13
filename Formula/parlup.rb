class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.6/parlup-darwin-arm64"
      sha256 "9046f1083f611def465c910b1770341ace00f40f73d1d9ff7517452aa6165f83"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.6/parlup-darwin-amd64"
      sha256 "91a4ac8dc35eecc0ee862afb39e23aaff1390c4a75b6fa13a3941df5809350a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.6/parlup-linux-arm64"
      sha256 "03b9919fdc13f28650bfcee7dbfae48dd2e47155aa3b200012eae4df178e94ec"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.6/parlup-linux-amd64"
      sha256 "86caafc9e39d0901e4abd1235de2cb6f5846aaefc572cf4834ec39f179892aba"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
