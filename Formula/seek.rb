class Seek < Formula
  desc "Fast filesystem path searcher"
  homepage "https://github.com/dusrdev/Seek"
  version "2.0.0"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/dusrdev/Seek/releases/download/2.0.0/seek-osx-arm64.zip"
      sha256 "8742f3705de2b3953d8051c9b98d8738814b41a355cbbe45a55bf1f91e49fb31"
    end

    on_intel do
      url "https://github.com/dusrdev/Seek/releases/download/2.0.0/seek-osx-x64.zip"
      sha256 "f266b776f8e4b11fe38360eea1d6759e18fd3faaafed155ede124a02843ade29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dusrdev/Seek/releases/download/2.0.0/seek-linux-arm64.zip"
      sha256 "00a9058a8f448e03b67dfabc669c1599b0a0b669e821b7be6b7e1228ddbe9a78"
    end

    on_intel do
      url "https://github.com/dusrdev/Seek/releases/download/2.0.0/seek-linux-x64.zip"
      sha256 "95a169358f2b7802fe1253c5519b3db3a50c3e95798e6f599831e12ee4e7650c"
    end
  end

  def install
    bin.install "Seek" => "seek"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/seek --version").strip
  end
end
