class Asroutes < Formula
  desc "List IPv4 or IPv6 IRR route-object prefixes for origin AS numbers"
  homepage "https://github.com/RouteObjects/asroutes"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/RouteObjects/asroutes/releases/download/0.3.0/asroutes-0.3.0-darwin-aarch64.tar.gz"
      sha256 "352c0d677cec491e2a649845513f310ab9e54b20aa30e7c14ff54e428bfe9313"
    end
    on_intel do
      url "https://github.com/RouteObjects/asroutes/releases/download/0.3.0/asroutes-0.3.0-darwin-x86_64.tar.gz"
      sha256 "fcd9121c920c4a986cb360db7c53f4cc64128ffc7532455db17b233cc99c7025"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RouteObjects/asroutes/releases/download/0.3.0/asroutes-0.3.0-linux-aarch64.tar.gz"
      sha256 "f1bc783a5a4394bcd4c0729890769ef6f39d0aa415404b60b4ee80657e305966"
    end
    on_intel do
      url "https://github.com/RouteObjects/asroutes/releases/download/0.3.0/asroutes-0.3.0-linux-x86_64.tar.gz"
      sha256 "11b2a9d590dd52050b4a1d0b5c57241130a9d1a61f5ed8117bd8f6da9d52e0ea"
    end
  end

  def install
    bin.install "asroutes"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/asroutes --version")
    assert_match "USAGE:", shell_output("#{bin}/asroutes --help")
  end
end
