class ThreatFinder < Formula
  desc "Runtime vulnerability scanner that flags network-exposed CVEs on a host"
  homepage "https://github.com/offseq/threat-finder"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/offseq/threat-finder/releases/download/v0.5.0/threat-finder-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "b9e12b27c3ae773202de045deb86d69e01113b3d1b3c619f71d205c5a9bb38e3"
    end
    on_intel do
      url "https://github.com/offseq/threat-finder/releases/download/v0.5.0/threat-finder-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "f270ca6e85fe16fe570dd47d84cf46bd743b0a790d7b98490a82c46521d8f8c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/offseq/threat-finder/releases/download/v0.5.0/threat-finder-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0792a3e6bd0171e7a32359b617904d4cc3a3f81797a6ffd5b264c0856e2a93ab"
    end
    on_intel do
      url "https://github.com/offseq/threat-finder/releases/download/v0.5.0/threat-finder-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "576fe956edf3dd115b6098824497b31c819e0b395c35296bb836fb04de81e79d"
    end
  end

  def install
    bin.install "threat-finder"
  end

  test do
    assert_match "threat-finder #{version}", shell_output("#{bin}/threat-finder --version")
  end
end
