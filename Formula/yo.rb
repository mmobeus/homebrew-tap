class Yo < Formula
  desc "Start, find and tear down coding sessions, each on its own git worktree"
  homepage "https://github.com/mmobeus/yo"
  version "0.2.13"
  license "MIT"

  depends_on "jq"

  # The arm64 sha256 comes first: update-formula.yml relies on the order.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_arm64.tar.gz"
      sha256 "737693a6e9019499f53beaa4c1bf7e1e7f62b0c33356245c0a718c35af91bdb6"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_amd64.tar.gz"
      sha256 "a470e324e705753e67cc2d0256c78f2aa1f690439bbffe3b4adf3a50c01ded6b"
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
