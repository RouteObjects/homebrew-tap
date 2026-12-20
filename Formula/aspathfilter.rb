class Aspathfilter < Formula
  desc "Generate Junos and Cisco IOS XE AS-path filters from origin ASNs"
  homepage "https://github.com/RouteObjects/aspathfilter"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/RouteObjects/aspathfilter/releases/download/0.1.0/aspathfilter-0.1.0-darwin-aarch64.tar.gz"
      sha256 "7cad5b9c8b49db478a0228b554e429fbf6e28fa422cda200476bcec44beeaf06"
    end
    on_intel do
      url "https://github.com/RouteObjects/aspathfilter/releases/download/0.1.0/aspathfilter-0.1.0-darwin-x86_64.tar.gz"
      sha256 "388c09440cc2a3c9a9194c4d6bcacc6bbd90075b3f2c5a62352c19f200015821"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RouteObjects/aspathfilter/releases/download/0.1.0/aspathfilter-0.1.0-linux-aarch64.tar.gz"
      sha256 "d8f70314c6960ed06e2e80ef56f01b4aaed665922e4980341f6106b4a01408a9"
    end
    on_intel do
      url "https://github.com/RouteObjects/aspathfilter/releases/download/0.1.0/aspathfilter-0.1.0-linux-x86_64.tar.gz"
      sha256 "3c997df17bf10844cda28b20505bc7934e562f7510512e99f4c1ff87a826cf42"
    end
  end

  def install
    bin.install "aspathfilter"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/aspathfilter --version")
    assert_match "USAGE: aspathfilter", shell_output("#{bin}/aspathfilter --help")
    assert_equal "ip as-path access-list 10 permit _64496$\n",
      pipe_output("#{bin}/aspathfilter --vendor ios-xe --number 10", "AS64496\n", 0)
  end
end
