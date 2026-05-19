class Difiko < Formula
  desc "Keyboard-driven TUI for reviewing local git PRs"
  homepage "https://github.com/lnenad/difiko"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.2/difiko-aarch64-apple-darwin.tar.xz"
      sha256 "cfae56e8d1c07e5f40d2103b9df527fc09fbed4ace12d8160d0f8a28fd336edf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.2/difiko-x86_64-apple-darwin.tar.xz"
      sha256 "fd92fc46fb07ef495f196e327a0b6e4fe2f3a9676991083a9ee8798d14a1fac0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.2/difiko-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bc13c44dd94446f037d5b04ec16038d97cbcec827bb59882ffd2ef0cb5b312c2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.2/difiko-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "25d3fcb06a5de795a1a58118efc6e60f9c38ba4920781930ee699631e03fb9ef"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "difiko" if OS.mac? && Hardware::CPU.arm?
    bin.install "difiko" if OS.mac? && Hardware::CPU.intel?
    bin.install "difiko" if OS.linux? && Hardware::CPU.arm?
    bin.install "difiko" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
