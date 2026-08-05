class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.2.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.4/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a357a46d8ac204beb59a60fdba521973edbf03032351a28d7ec7d4ed316cde90"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.4/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "050b9a4f3fc6b7ea528edeab4b9738262af3618dfaee57d51ae6893ed9c207b4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.4/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7646ffe7b1358d7cf23ec053cc4b583b02b18ccbd59ac0ad97eb028f26470e43"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.2.4/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "133a4a184b8a0fe3903b3c0f012c7d1fe1477122b066146dc79680a382edb41b"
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
