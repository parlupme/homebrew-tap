class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.3/parlup-darwin-arm64"
      sha256 "efcebfc0d081fc5274b7ba65d297e2a94df5898716f71ebbdd2a03a7a85fb9f0"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.3/parlup-darwin-amd64"
      sha256 "da3afd4305efddddb4dc43cbe08194a96a480e5056fda0da59939249ab3ab91e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.3/parlup-linux-arm64"
      sha256 "ad260aeb6929d1d1a3202a23ff5bec8d0ee997cabb2c00ed80e46506a4fa1acd"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.3/parlup-linux-amd64"
      sha256 "1f3cb0e32091ecd51237f4de93cd1e4fd7c5260ebadd339b5696cbecc2669277"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
