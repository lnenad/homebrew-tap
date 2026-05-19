class Difiko < Formula
  desc "Keyboard-driven TUI for reviewing local git PRs"
  homepage "https://github.com/lnenad/difiko"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.3/difiko-aarch64-apple-darwin.tar.xz"
      sha256 "87f9a88df3e0fb46ae206b54ffa47ffdf0d02c59fa8bfc0ef897d503184cf003"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.3/difiko-x86_64-apple-darwin.tar.xz"
      sha256 "fb639ff045beb94fb7ebac8ad093c14e796e52c1d5741a728c11e0e804113842"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.3/difiko-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5cd1a02ecd719fabf67aaea1b41e6d016c7b0cea7de9be0ef9da75de238944e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.3/difiko-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bb48331b53cb8e57cfb2a8870e9e37e043ebf45657b7924005c6fffaaebf800c"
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
