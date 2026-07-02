class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.0/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "bfb7c93d363acc6fe3879ece04d81a1a1fe3e74f650b1fd619aa41a49416e27a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.0/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "379466f77bcef60bc5a9e10c2e6288902857add0ecbe818a23401c024d763133"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.0/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2628a994ef2d938abb2b3d8afcc0ebfd972969b805d04b1382596c3b8c2c2d34"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.0/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "679468613a3b2aafca20f353d236d5ca7b29ee287f669623f540ddf95b41a3cc"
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
    bin.install "infino" if OS.mac? && Hardware::CPU.arm?
    bin.install "infino" if OS.mac? && Hardware::CPU.intel?
    bin.install "infino" if OS.linux? && Hardware::CPU.arm?
    bin.install "infino" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
