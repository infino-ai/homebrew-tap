class InfinoCli < Formula
  desc "Command-line interface for infino: SQL, full-text, and vector search over object storage."
  homepage "https://github.com/infino-ai/infino-cli"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.5.0/infino-cli-aarch64-apple-darwin.tar.xz"
      sha256 "46b9aaecefa31e3a115199d810d3568f0abcd3de169d99901853e2ca69aad9e2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.5.0/infino-cli-x86_64-apple-darwin.tar.xz"
      sha256 "8edc45af9fe3758b3e9e013e1c593a909889df47a4a916a51496dac7733eb58e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.5.0/infino-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e31a025903209f15ef8cbecc9bdc1ebc2aaae289c1b42da40d7b31993c325d32"
    end
    if Hardware::CPU.intel?
      url "https://github.com/infino-ai/infino-cli/releases/download/v0.5.0/infino-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "eb580eef198ea1f4562dd077ff3b64152e8725dc0ecf47daba758d0a8f49bc46"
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
