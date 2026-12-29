# Rendered by the marquee release workflow (.github/scripts/render_formula.py).
class Marquee < Formula
  desc "Markdown toolkit for the terminal: lint, format, query, transform and render"
  homepage "https://github.com/mtrense/marquee"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.5.0/mrq-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "c1d3e891eb3291de90a6cc9276e540bc23f682244d61def78a9217315a21911f"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.5.0/mrq-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "90cb4899edc20b3c5c7b1b484ae350cd1c42b5ddbff088cfcc0f33befee86149"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.5.0/mrq-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d4683a99365e00ae5e6078b9adcf0b01a41445d8e3012dcf92327e2f67a58ba3"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.5.0/mrq-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3deb6dbc6b527fbbffc6281d02c3a45b7b538216b8e0559d30c809e65d6ffd56"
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
