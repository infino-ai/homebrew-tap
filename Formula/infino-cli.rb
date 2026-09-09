class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.7.0/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "5c18edb3eeca3dd555e7b5817e86318f47fcd3c8f50adef1bbfc1109c2ba2ce5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.7.0/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "37f5714c3fec7c4ea56c8dbc5f0d582dc66706ffb79ab76d58f28d3b8492ec03"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.7.0/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c4526f0a41a6a34a1f34837888e08f896865c2b287635e238b814bbf76eef3f1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.7.0/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aea06c04b0ea13461c60efbbbe7dd9223754c66233e32104529d3d75160906cd"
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
