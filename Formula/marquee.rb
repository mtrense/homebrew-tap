# Rendered by the marquee release workflow (.github/scripts/render_formula.py).
class Marquee < Formula
  desc "Markdown toolkit for the terminal: lint, format, query, transform and render"
  homepage "https://github.com/mtrense/marquee"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.6.1/mrq-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "4a0c76302c9f6f78a003b5ab4ac506faeac64daa6a465fbb5506ba334099f5e9"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.6.1/mrq-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "2e4bff024f44d877aee4d14d88d33829e635cb610a336c6f69deadae2b2da0a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.6.1/mrq-v0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d978707e5d55ee3e7d12909ae6550adac4662634469d650ab439811cd0d171be"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.6.1/mrq-v0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "14d06a7690e70793129481ae4247d9d4c73114deb8b5be1f3f769989f0ed5b03"
    end
  end

  def install
    bin.install "mrq"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/mrq.bash"
    zsh_completion.install "completions/_mrq"
    fish_completion.install "completions/mrq.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mrq --version")
  end
end
