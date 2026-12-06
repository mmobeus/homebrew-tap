class Yo < Formula
  desc "Start, find and tear down coding sessions, each on its own git worktree"
  homepage "https://github.com/mmobeus/yo"
  version "0.2.17"
  license "MIT"

  depends_on "jq"

  # update-formula.yml sets each sha256 on the line after its url.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_arm64.tar.gz"
      sha256 "c6868886212d8f96bea4563a669b57fb52e5b9d0e33820cad525ed3cc63ed2f1"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_amd64.tar.gz"
      sha256 "2bb00c8dea8368797d810a52222283f0670ceb391dcb42dfbc7b31f3cc852295"
    end
  end

  on_linux do
    # yo's only runner on Linux.
    depends_on "tmux"

    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_arm64.tar.gz"
      sha256 "148bec43dacaa5093ef40f3be7c8ea27e9fbc1d2e310c1b523ba804493b3cc55"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_amd64.tar.gz"
      sha256 "73a6daa0b29dd16ba41b472158abe3296b8254e1f89441764ec6a1635832e46c"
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
