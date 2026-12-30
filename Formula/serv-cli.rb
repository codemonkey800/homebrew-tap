class ServCli < Formula
  desc "Self-hosted file server with a web file browser, uploads and WebDAV"
  homepage "https://codemonkey800.github.io/serv/"
  version "0.8.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.8.1/serv-cli-aarch64-apple-darwin.tar.xz"
      sha256 "12369ca58d2d5dcce6f02584461b3993f220cda6c67b4b916dc6fbe8622580f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.8.1/serv-cli-x86_64-apple-darwin.tar.xz"
      sha256 "3ac9df20ea328fc73ac8aea9f7c6c5b4528f9e0501b6b33531b6ff37af10a975"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.8.1/serv-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "26e919b365759e92b57986a638e9abdf79bf127b9eb463ac663be94391b4e313"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.8.1/serv-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "fb1e666e5b2558c1f7a62547e69958d7245d250963f4cf363a0a570e38e0cd6b"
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
