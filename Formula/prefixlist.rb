class Prefixlist < Formula
  desc "Generate Junos and Cisco IOS XE prefix lists from route prefixes"
  homepage "https://github.com/RouteObjects/prefixlist"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/RouteObjects/prefixlist/releases/download/0.1.0/prefixlist-0.1.0-darwin-aarch64.tar.gz"
      sha256 "0984e0449498974e507ebe4ac913d2d709e92f32f7a2f275acacc8432a9bf376"
    end
    on_intel do
      url "https://github.com/RouteObjects/prefixlist/releases/download/0.1.0/prefixlist-0.1.0-darwin-x86_64.tar.gz"
      sha256 "e8dd4ea87fd4b6b5a3fa5616e2d135335b54c2ad09e7c8e1c1ebb2ff01424259"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RouteObjects/prefixlist/releases/download/0.1.0/prefixlist-0.1.0-linux-aarch64.tar.gz"
      sha256 "66e1661b3841d289c240d10e67f069c8e21c2d082606e4d48b513416ed83bae8"
    end
    on_intel do
      url "https://github.com/RouteObjects/prefixlist/releases/download/0.1.0/prefixlist-0.1.0-linux-x86_64.tar.gz"
      sha256 "38dc02bd8fd0481312c4dfe8055ceff2181881f1a5fb7cab972bcf778e5cc804"
    end
  end

  def install
    bin.install "prefixlist"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/prefixlist --version")
    assert_match "USAGE: prefixlist", shell_output("#{bin}/prefixlist --help")
    assert_equal "set policy-options prefix-list CUSTOMERS 192.0.2.0/25\n",
      pipe_output("#{bin}/prefixlist --vendor junos --name CUSTOMERS", "192.0.2.0/25\n", 0)
  end
end
