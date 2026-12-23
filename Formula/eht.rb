class Eht < Formula
  desc "EHT — terminal UI for the jcode coding agent"
  homepage "https://github.com/smartcrabai/eht"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.2.2/eht-aarch64-apple-darwin.tar.xz"
      sha256 "e96f1c1654d02ee62a68cce84afb16f458cf1817ae1d7f3207cdaa97cc432e1f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.2.2/eht-x86_64-apple-darwin.tar.xz"
      sha256 "af5435d5f6b747bca2cd48b901cd995598457f694d730ba360d3ec9237bc39c0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.2.2/eht-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8eea2daddfb66093bf159b2164f74a2bf9212eee4e462b42dd1397dd9c40dd2a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.2.2/eht-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5ac5e0757cb0a419c977eb59f39475dabbf2b2432787a5af0f98482179c0c271"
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
