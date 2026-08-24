class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.4.0/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "faace6ec72b576a09dd2b1c0fd129f4e53f3cf4026b5cafe466e6a049211d7d8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.4.0/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "adae1ba15a7d023553dea2e09f1509eb755856ec1fe52c51f1b2411fc38e1c2c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.4.0/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d5ace65a117d62840d5d6409bb0a782dacdabefebf38a29f4106d4c5ee08bfd3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.4.0/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0bae04fb02ba7f19b852cc811be18b361e14d62cafa253f603f9c12af57e2da5"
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
