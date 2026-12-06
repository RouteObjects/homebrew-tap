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
      url "https://github.com/RouteObjects/asroutes/releases/download/0.4.0/asroutes-0.4.0-darwin-aarch64.tar.gz"
      sha256 "391d8d2d332836bcce926daa79b9822355e3981fb1882e5c2dcf32a315486062"
    end
    on_intel do
      url "https://github.com/RouteObjects/asroutes/releases/download/0.4.0/asroutes-0.4.0-darwin-x86_64.tar.gz"
      sha256 "2646ff23814df1dbee45bdae63c6cf00744f4b3643e50bcb372ca9da0355f964"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RouteObjects/asroutes/releases/download/0.4.0/asroutes-0.4.0-linux-aarch64.tar.gz"
      sha256 "20eb3fdae352ad84752d5852f45f9e35ecd4175d7979eff53df62422bfb7b2c1"
    end
    on_intel do
      url "https://github.com/RouteObjects/asroutes/releases/download/0.4.0/asroutes-0.4.0-linux-x86_64.tar.gz"
      sha256 "c8c6a286a8fd300d1dd7c2c8658bf36bc7e83ba1d66ef2b842a2ffd0500a00e9"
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
