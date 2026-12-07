class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.4.1/parlup-darwin-arm64"
      sha256 "9919d597b43c425471975f9f937c928244ef3d23d39f28e3a38ff9908613d019"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.4.1/parlup-darwin-amd64"
      sha256 "cafdbccdf3849f28f54ccae2199773c1a956a6f109aea41b7eaf6e5549a5579d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.4.1/parlup-linux-arm64"
      sha256 "e9551aed7c2720f5e127c891b7324a3dfba4f0f34a34518cc77c4ee74b48775a"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.4.1/parlup-linux-amd64"
      sha256 "845eadaac0b4729d8a24b6e1facd48a593cde3f6d43d4fb435716a639817cfda"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
