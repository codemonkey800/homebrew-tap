class ServCli < Formula
  desc "A fast, single-binary static file server with a built-in file browser and viewers"
  homepage "https://github.com/codemonkey800/serv"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.6.0/serv-cli-aarch64-apple-darwin.tar.xz"
      sha256 "0befff907e56eb7ee3fed84e9eccbd6fb7fa04160905b2bc8891dfde356466b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.6.0/serv-cli-x86_64-apple-darwin.tar.xz"
      sha256 "c18896f7398258ba05c47108afb5851c5b470d74f97384771ed66946c77e36e5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/codemonkey800/serv/releases/download/v0.6.0/serv-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "c0417c39a2a951d21a3590735aa55c0896c45e14cbdf57207a1690bb6a7ab0e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codemonkey800/serv/releases/download/v0.6.0/serv-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e8fb46f14f919614aca29cf94315fa900f9a7d96642a5d4e9d526367d6609cd6"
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
