# Rendered by the marquee release workflow (.github/scripts/render_formula.py).
class Marquee < Formula
  desc "Markdown toolkit for the terminal: lint, format, query, transform and render"
  homepage "https://github.com/mtrense/marquee"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.4.0/mrq-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "a63fb484fd906efe60be2c59176246f700c5a48ed9408067cb3f8851566484f7"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.4.0/mrq-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "8152f74ee76ddd62c1747b191f63fd24f08536551c00c5cbb4a8de650f89c4ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mtrense/marquee/releases/download/v0.4.0/mrq-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce5ad4c97ee5dfb5f14e41b9541149cd506da341913008e197f5195702518b7e"
    end

    on_intel do
      url "https://github.com/mtrense/marquee/releases/download/v0.4.0/mrq-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bafe4fa04215a6a04a1b039bac34c6c75907092bef47eed22f32908954295b99"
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
