class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "1.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v1.1.0/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "269f9d3dc3f9ce439da08403d3a2ce213f825ad69be5575f0863ae3fa8c12440"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v1.1.0/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "3dd4486b867777382bc05ee4edb9b81c33fe425afbab0d60036a16d280597b98"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v1.1.0/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "488db5b3738c9e8e8fbe6f26354f13f28ed894153e572f30509896c4d0f52bf7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v1.1.0/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "255ff2da9662efc5a1023dcd71028146efe54cb448ed025aff26f2648907a807"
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
