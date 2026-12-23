class Eht < Formula
  desc "EHT — terminal UI for the jcode coding agent"
  homepage "https://github.com/smartcrabai/eht"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.2.0/eht-aarch64-apple-darwin.tar.xz"
      sha256 "cb03527c714461114a9bee09747b52f62930e4241bbdb6ea46a478dc5ccd3436"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.2.0/eht-x86_64-apple-darwin.tar.xz"
      sha256 "5cd62c01d2d0d265fae5f874cd2d702d8a02da8355132333a172686ba531eb9e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.2.0/eht-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1f3cfe43d7bf668060a8f248e15eaa487940b96473c168ec881bacf7d2d778f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.2.0/eht-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "663be92462abb153d95b4605a3e0d233af01cd2760966db46c2f7e8358a0bb8e"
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
