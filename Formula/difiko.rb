class Difiko < Formula
  desc "Keyboard-driven TUI for reviewing local git PRs"
  homepage "https://github.com/lnenad/difiko"
  version "0.1.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.4/difiko-aarch64-apple-darwin.tar.xz"
      sha256 "c29eff45164417ef9e7b8c3dfff35393ee3608fca2ede9b54bcb5db502d5a3ed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.4/difiko-x86_64-apple-darwin.tar.xz"
      sha256 "bbfc6913a42610867df70504ebab9a7b396326c097ac2ade9263e6e3ab43be16"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.4/difiko-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "03193b82c2fbea5ed26f045a23c19ae86ee1d427aacd542a139ff4d4d29d90e0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lnenad/difiko/releases/download/v0.1.4/difiko-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d8e32570aec1ccad9041488604f49892e9bfa91cace4abb488742903d2c02be8"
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
