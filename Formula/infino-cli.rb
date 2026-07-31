class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.2/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "6fda0007cda7bcb2eced284feb24778c43ad3e951fed8ec563d9089dbc88e085"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.2/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "720189c0474e157a29256e143b6eee8d6b68c2272531ff5820980fec14dcd404"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.2/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "99f5d43ec0f3657d50c950f3aa0ded225e0de2ad5b20f6c87bd5e96312e295d3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.2/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1fabbd85cd46f1252c7c45032a94e318417c794b0c5ad9212a01ff604d3dfcc2"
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
