class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.1/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "3483551d9bb19c547b377d8dc9d961a23747c5c6940bc66ce63c9748509a8b4d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.1/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "232c4905bfc540700d2877da5e73ac1f4bd9034f101c7f7484e949244555a999"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.1/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e234e9a5ca278f577952829c02d0218921c7d3234c30fb641e696339659c3dc7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.1/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d96b364e6b2abd659e540a776eba3413692b06e9e8eea6d76a6951e404014984"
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
