class Yo < Formula
  desc "Start, find and tear down coding sessions, each on its own git worktree"
  homepage "https://github.com/mmobeus/yo"
  version "0.2.9"
  license "MIT"

  depends_on "jq"

  # The arm64 sha256 comes first: update-formula.yml relies on the order.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_arm64.tar.gz"
      sha256 "255362d0689efd13ae3c99fa34e5e6f4403cb0eafaca5ac5392b2ad20cbde0c5"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_amd64.tar.gz"
      sha256 "eabd211a65aa024def37470c73b125610f6b6f3a44981ba50799124f177b95cb"
    end
  end

  def install
    bin.install "yo"
  end

  def caveats
    <<~EOS
      Run `yo setup` to install yo's skills, settings layer and statusline
      (and, once, a starting config). Run it again after upgrading.
    EOS
  end

  test do
    assert_match "yo #{version}", shell_output("#{bin}/yo --version")
  end
end
