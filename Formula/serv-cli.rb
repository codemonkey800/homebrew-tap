class ServCli < Formula
  desc "A fast, single-binary static file server with a built-in file browser and viewers"
  homepage "https://github.com/codemonkey800/serv"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.5.0/serv-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a371e3464eb3aeb4673159106e782d8dc36086fedbe8b5a2a396686591e816f6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.5.0/serv-cli-x86_64-apple-darwin.tar.xz"
      sha256 "4ee32208a022aafd9e948d508e641da27f58c6c6e4fc106e40bfac9588d74cad"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.5.0/serv-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "f994c525fabb20e5aa436353e9a336b6ff1038d0aabe4d6b76469754ebd2f454"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.5.0/serv-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "bba28aa69506f52e5ce676dce8d85407691a092d26b9aa0b39325ac464005291"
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
