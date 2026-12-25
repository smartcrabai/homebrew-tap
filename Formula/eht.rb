class Eht < Formula
  desc "EHT — terminal UI for the jcode coding agent"
  homepage "https://github.com/smartcrabai/eht"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.6.0/eht-aarch64-apple-darwin.tar.xz"
      sha256 "397730e4618a7b145da634ba572a341d1e128416dcf1e916d0c0ee6c66888a6b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.6.0/eht-x86_64-apple-darwin.tar.xz"
      sha256 "dd03bdd3426d778b69fe47dccc2f1446204bc8a7901728c15e0edd179f5f330c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.6.0/eht-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "320b2a64e567236368f754f7dfa1c187bb9d2292163ebf582926b845978545d7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.6.0/eht-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8279d581afa54be8a270e503493f5655b78ac346b9a31d7afade87a67d78e770"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "eht"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "eht"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "eht"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "eht"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
