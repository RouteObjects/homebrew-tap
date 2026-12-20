class Irrresolve < Formula
  desc "Resolve IRR AS-sets and route-sets using IRRd"
  homepage "https://github.com/RouteObjects/irrresolve"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/RouteObjects/irrresolve/releases/download/0.2.0/irrresolve-0.2.0-darwin-aarch64.tar.gz"
      sha256 "3ff69e062bbec5d0d2566ae8cce9aefb6b748eb609ec4457b7f0e2db7e97e2c0"
    end
    on_intel do
      url "https://github.com/RouteObjects/irrresolve/releases/download/0.2.0/irrresolve-0.2.0-darwin-x86_64.tar.gz"
      sha256 "ff5b9040486f2cbd3d3d9739e45d2faad7943ae3751ea020761d8ed9b41bd05b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RouteObjects/irrresolve/releases/download/0.2.0/irrresolve-0.2.0-linux-aarch64.tar.gz"
      sha256 "9c44c4a7415a4db796737c8d50c21faaa74fe9d97f9009de24005edcf7ee59ef"
    end
    on_intel do
      url "https://github.com/RouteObjects/irrresolve/releases/download/0.2.0/irrresolve-0.2.0-linux-x86_64.tar.gz"
      sha256 "6bf79f40187ad7ad682be5f86295b2676dbfd2eb7e7d183a032ac4ef605ade68"
    end
  end

  def install
    bin.install "irrresolve"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/irrresolve --version")
    assert_match "USAGE: irrresolve as-set", shell_output("#{bin}/irrresolve as-set --help")
    assert_match "USAGE: irrresolve route-set", shell_output("#{bin}/irrresolve route-set --help")
    assert_match "Expected an AS-set name", shell_output("#{bin}/irrresolve as-set AS64496 2>&1", 64)
  end
end
