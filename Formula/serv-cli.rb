class ServCli < Formula
  desc "Self-hosted file server with a web file browser, uploads and WebDAV"
  homepage "https://codemonkey800.github.io/serv/"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.8.0/serv-cli-aarch64-apple-darwin.tar.xz"
      sha256 "2dab2ef37ad948f51e14f409345f7e2b3862e27a523169d9d9266df03d3cb842"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.8.0/serv-cli-x86_64-apple-darwin.tar.xz"
      sha256 "38bbea9966d87f527f948ca44b79ee582e69ed60cefeb1cfd6e3d6ac4de8959b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.8.0/serv-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "e65759a96645eb94a3c0d9cd31082e1c6a51f6b2671e7b84a2714320b614b955"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.8.0/serv-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "23b3b7a7e7b54c21ae98dd9b5b995d1655f824aa56b0db5fd518ce9a38a57144"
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
