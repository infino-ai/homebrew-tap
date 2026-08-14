class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.3.0/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "dc5e98bf969b2c9d2ddad7c078f8e43e9d1a8e6b43e118a6fc49f85e040551a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.3.0/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "e3930b750ba7a8066a5b9a0e4973c45b7b952c682ff4ae0f2a7923b28870ed8a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.3.0/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "89ca9e6ba75ec6d8f438b753d5a1814261fc9ad71deac54b759f5160418885aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.3.0/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "07769244fc0722faeb99f44d479fdeb1b05ed2f39bd930b3ca2eb788b45c565a"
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
      bin.install "infino"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "infino"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "infino"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "infino"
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
