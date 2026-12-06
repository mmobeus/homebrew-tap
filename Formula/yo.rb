class Yo < Formula
  desc "Start, find and tear down coding sessions, each on its own git worktree"
  homepage "https://github.com/mmobeus/yo"
  version "0.2.19"
  license "MIT"

  depends_on "jq"

  # update-formula.yml sets each sha256 on the line after its url.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_arm64.tar.gz"
      sha256 "e2c4db9b6a599bab6010e1b56ce866cf2f738c809a6c803a428d9906d1159f46"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_amd64.tar.gz"
      sha256 "deeb2723af258d25c3a519eda616942e13491b7ca8a7c3f2bf28dc7243d74785"
    end
  end

  on_linux do
    # yo's only runner on Linux.
    depends_on "tmux"

    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_arm64.tar.gz"
      sha256 "9b7186350b7342acca49c59cd1b8014a27ec6a2c41d83c0a4789eee572797b70"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_amd64.tar.gz"
      sha256 "b06c80f31fce0a7c6ec7799148aa0bee269532e7b96053c3da998e851e506056"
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
