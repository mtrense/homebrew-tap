# Rendered by the marquee release workflow (.github/scripts/render_formula.py).
class Marquee < Formula
  desc "Markdown toolkit for the terminal: lint, format, query, transform and render"
  homepage "https://github.com/mtrense/marquee"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.4.1/mrq-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "6d1d1ad4347b5dc6c1ad7b7b0e598d12dcafbcf22a332e0e1fefed345ad82c74"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.4.1/mrq-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "07ca2b30a7bf6a23c725bf45ea42f35fad8c25eaa047bfa26aa30fb43f53c299"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.4.1/mrq-v0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c4b638deaa8fdcf89b80071719bee8b44b8707e1726ddce6188959abbd76d5fe"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.4.1/mrq-v0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "466379183a93786a1ce08c4393f244f30708f46fe3ceae97a754ff03298e8c28"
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
