class ServCli < Formula
  desc "A fast, single-binary static file server with a built-in file browser and viewers"
  homepage "https://github.com/codemonkey800/serv"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.7.0/serv-cli-aarch64-apple-darwin.tar.xz"
      sha256 "b5e93576c3a64faa8e3797a8506c27759a13639d0838ac6acacc86cb708438e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.7.0/serv-cli-x86_64-apple-darwin.tar.xz"
      sha256 "6a4fd1f65e78e082dfa40789ad64bea2f5f88957f595aebd91193063da571677"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.7.0/serv-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "395bb03a90cb574555359dc9d1ce27355524e1986e08a4d01647e4e06043cafa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.7.0/serv-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "2df456d3ce1d31dd7370b136cdb91ffaf83b82d6fbdf6f8118d3d70c251863c5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-pc-windows-gnu":             {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "serv"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "serv"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "serv"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "serv"
    end

    install_binary_aliases!
    generate_completions_from_executable(bin/"serv", "--completions")
    (man1/"serv.1").write Utils.safe_popen_read(bin/"serv", "--manpage")

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
