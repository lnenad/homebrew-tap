class Difiko < Formula
  desc "Keyboard-driven TUI for reviewing local git PRs"
  homepage "https://github.com/lnenad/difiko"
  version "0.1.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.5/difiko-aarch64-apple-darwin.tar.xz"
      sha256 "3af4be3057180df620855889e17693741ab9117b7cf47bee9d0c25d08a6e2ccd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.5/difiko-x86_64-apple-darwin.tar.xz"
      sha256 "42751303e56b3a1baab09ddac1c96722e8c668d280e9b47c86fd37d93aa5c9b3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.5/difiko-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "36a5449f4b8ea431f048160f5317c096bbcb5e173a83a6e6367e77e26eab4f89"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.5/difiko-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9105f3366b004d6dbbd51d938d8446bc27b13135f10eb84b2a09285e24f59944"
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
