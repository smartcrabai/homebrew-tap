class Eht < Formula
  desc "EHT — terminal UI for the jcode coding agent"
  homepage "https://github.com/smartcrabai/eht"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.1.1/eht-aarch64-apple-darwin.tar.xz"
      sha256 "f94a02ff8a2369bbece7c2558baef7e844222b166a8634029591d1f177a5ad01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.1.1/eht-x86_64-apple-darwin.tar.xz"
      sha256 "70911dd0939b9e855b530b357f15943849d20b04a1a5c634670276a548f001b5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.1.1/eht-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "14ac24240e28778094553b69e4c9964b767baec3ae8bd3cf25349f648166e6d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.1.1/eht-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a018f5bdcaab2223671ac6ad04cb6173eabefa52fc074702efb53618da190083"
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
