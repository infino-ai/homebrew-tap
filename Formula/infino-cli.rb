class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.1.0/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "623b6b5484d4bdcaed1e72a20bb6023dee6ca31382cf2dab7de0d4782c8f40a8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.1.0/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "5fc5806806e214b901dea435a3d1e879e560239332950783ef8cc0eb6e06c63a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.1.0/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eae1558e1c5b74a469c12fc784bcf8eb4ff9ce24ad315de9d1ec56cc3f7f7fea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.1.0/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2dd007b58a85f040cafe02d1dcffbaa18e87a12f5394005b8c0a308f44a74f81"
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
