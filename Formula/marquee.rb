# Rendered by the marquee release workflow (.github/scripts/render_formula.py).
class Marquee < Formula
  desc "Markdown toolkit for the terminal: lint, format, query, transform and render"
  homepage "https://github.com/mtrense/marquee"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.6.0/mrq-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "30642eb5a6a83ba0dd4d066a436ee2e194e36718037cc0011bfa1ab9fb96a056"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.6.0/mrq-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "d19ac6e207303d4482f5482d722f44d6aba10b9aeec1dde5206a718ace1aaea2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.6.0/mrq-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c2788be7b7691a0b1aee65cd7ff23b2d88a29882563db540b89d1845958047e"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.6.0/mrq-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2985757dc3970d2ba5ab1bea8f2c48545ebaf5f397a72434fd143e412992a96f"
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
