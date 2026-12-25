class Eht < Formula
  desc "EHT — terminal UI for the jcode coding agent"
  homepage "https://github.com/smartcrabai/eht"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.6.1/eht-aarch64-apple-darwin.tar.xz"
      sha256 "35c9d93dd74fdebfeaa4ab002bccda73c1abdbb0cc9ca56639640d87cd770285"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.6.1/eht-x86_64-apple-darwin.tar.xz"
      sha256 "128fc694b64eb38b79a6843664e5fc84548f6354e9e23c958513fd58b476e6c5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartcrabai/eht/releases/download/v0.6.1/eht-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2402a371ffcdb75a48cf6aaf750a4fcd267c48812fd7a474473f4862a8bf3415"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartcrabai/eht/releases/download/v0.6.1/eht-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5e593e9cc5b49c32b7147fc2469d4582490ef8ac81cca702246763e92725a476"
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
