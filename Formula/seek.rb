class Seek < Formula
  desc "Fast filesystem path searcher"
  homepage "https://github.com/dusrdev/Seek"
  version "2.1.0"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/dusrdev/Seek/releases/download/2.1.0/seek-osx-arm64.zip"
      sha256 "45a49fd9532c37506a4b897df96d2d332aee5249e0256bd5a44284bbd5ec79e6"
    end

    on_intel do
      url "https://github.com/dusrdev/Seek/releases/download/2.1.0/seek-osx-x64.zip"
      sha256 "58e99e241ca3c939b178c9dafa38e4648f7102b95ec64b9e56e4216de1fd58c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dusrdev/Seek/releases/download/2.1.0/seek-linux-arm64.zip"
      sha256 "915e8a3a578057678720f11681bdf390394b1596b76f4f749ec1b497637c662c"
    end

    on_intel do
      url "https://github.com/dusrdev/Seek/releases/download/2.1.0/seek-linux-x64.zip"
      sha256 "14e8d0a9ed787a042a49b7512d98d09d7c408a81cc15e8ac6156d443ac8ab9f3"
    end
  end

  def install
    bin.install "Seek" => "seek"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/seek --version").strip
  end
end
