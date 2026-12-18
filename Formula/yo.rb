class Yo < Formula
  desc "Start, find and tear down coding sessions, each on its own git worktree"
  homepage "https://github.com/mmobeus/yo"
  version "0.2.22"
  license "MIT"

  depends_on "jq"

  # update-formula.yml sets each sha256 on the line after its url.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_arm64.tar.gz"
      sha256 "4c6e03495f89ff0cbd8fa061386814c611d288c4c6dda5ea3a85c0d6062064ce"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_amd64.tar.gz"
      sha256 "ae8c51de7ca6fab8f755e1037475e53771c4170f3efe498efb58eadac1ce2ced"
    end
  end

  on_linux do
    # yo's only runner on Linux.
    depends_on "tmux"

    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_arm64.tar.gz"
      sha256 "b2afffae2e69c8e2377ba810f88e1fdbb26ba9f28403efb04da35fe04a071002"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_amd64.tar.gz"
      sha256 "bf40297db3fe98a7834bc39321b13de050baf93f8d8d2b15fbb80ebbcef082a0"
    end
  end

  def install
    bin.install "yo"
    # The menu bar app (`yo app`), in the macOS tarballs from the release
    # after 0.2.17. yo looks for it beside its own binary in the Cellar.
    bin.install "yo.app" if OS.mac? && File.exist?("yo.app")
  end

  def caveats
    <<~EOS
      Run `yo setup` to install yo's skills, settings layer and statusline
      (and, once, a starting config). Run it again after upgrading.

      On macOS, `yo app` opens the menu bar app. After upgrading, quit it
      (its menu bar item's menu) and run `yo app` again.
    EOS
  end

  test do
    assert_match "yo #{version}", shell_output("#{bin}/yo --version")
  end
end
