class ThreatFinder < Formula
  desc "Runtime vulnerability scanner that flags network-exposed CVEs on a host"
  homepage "https://github.com/offseq/threat-finder"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/offseq/threat-finder/releases/download/v0.6.0/threat-finder-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "cc55899cb63a3c87061d4a27d8371c22e8c408562beddaa985e664ec57495da7"
    end
    on_intel do
      url "https://github.com/offseq/threat-finder/releases/download/v0.6.0/threat-finder-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "c0e6ffb1a26f96bf727e8292e744a031c8c6ddd21a26c8557b03061896c25fef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/offseq/threat-finder/releases/download/v0.6.0/threat-finder-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "377fa8c2d4caee0038d57e7b756f5ea3d95f500421153a91545e0316a35013c0"
    end
    on_intel do
      url "https://github.com/offseq/threat-finder/releases/download/v0.6.0/threat-finder-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b64fe01d9b9dc8dc7f4ad1b684ad2943efdab1f1c3b3e577a12e509ae8ddc79c"
    end
  end

  def install
    bin.install "threat-finder"
  end

  test do
    assert_match "threat-finder #{version}", shell_output("#{bin}/threat-finder --version")
  end
end
