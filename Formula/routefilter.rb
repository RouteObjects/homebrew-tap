class Routefilter < Formula
  desc "Generate BGP import policies that pair exact prefixes with origin ASNs"
  homepage "https://github.com/RouteObjects/routefilter"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/RouteObjects/routefilter/releases/download/0.1.0/routefilter-0.1.0-darwin-aarch64.tar.gz"
      sha256 "a9f4387f86af8ce6eec559dd59817df716473ce9fdf5d041374620075713cd78"
    end
    on_intel do
      url "https://github.com/RouteObjects/routefilter/releases/download/0.1.0/routefilter-0.1.0-darwin-x86_64.tar.gz"
      sha256 "8ff3a10903794412647892000e92a551df454a05c23969d68d68a70a3297f294"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RouteObjects/routefilter/releases/download/0.1.0/routefilter-0.1.0-linux-aarch64.tar.gz"
      sha256 "0c0568289f3bf54aaa69f01ffa7d41651bf1741b32138e1bea6eb4c2a01641f2"
    end
    on_intel do
      url "https://github.com/RouteObjects/routefilter/releases/download/0.1.0/routefilter-0.1.0-linux-x86_64.tar.gz"
      sha256 "1b7c9de6f8c0889a8bffffb41bdedfd03e4982acaf4613ff18990321ffc8f516"
    end
  end

  def install
    bin.install "routefilter"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/routefilter --version")
    assert_match "USAGE: routefilter", shell_output("#{bin}/routefilter --help")

    snapshot = '[{"asn":64496,"prefixes":["192.0.2.0/25"]}]'
    assert_equal <<~EOS, pipe_output("#{bin}/routefilter --vendor frr --name LAB", snapshot, 0)
      ip prefix-list LAB-P1 permit 192.0.2.0/25
      bgp as-path access-list LAB-AS64496 permit _64496$
      route-map LAB permit 1
       match ip address prefix-list LAB-P1
       match as-path LAB-AS64496
      exit
      route-map LAB deny 2
      exit
    EOS
  end
end
