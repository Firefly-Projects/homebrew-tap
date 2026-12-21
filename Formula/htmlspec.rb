# Rendered by cargo xtask render-formula from the SHA256SUMS of the release it names. The next
# release replaces it, so a change belongs in packaging/homebrew/htmlspec.rb.in.
class Htmlspec < Formula
  desc "Validate, format, and archive specifications kept as HTML documents"
  homepage "https://github.com/Firefly-Projects/htmlspec"
  # Homebrew reads the version from the tarball addresses below. The binary embeds Mermaid, Vega,
  # Vega-Lite, and Vega-Embed, and the libraries bundled inside them, whose licenses are the
  # license field of crates/htmlspec-assets/Cargo.toml, with every text in THIRD-PARTY-LICENSES.
  # It is built from Rust crates, whose licenses CRATE-LICENSES credits and holds the texts of.
  # This is the two joined, and cargo xtask crate-notices --check refuses any other set.
  license all_of: ["MIT", "BSD-3-Clause", "ISC", "Apache-2.0", "Unlicense", "Zlib", "Unicode-3.0", "MIT-0", "MPL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Firefly-Projects/htmlspec/releases/download/v1.5.0/htmlspec-1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "351510cf1a839616099b3d8179067e50694199c14f52d504b5de4ab64d4254a7"
    end
    on_intel do
      url "https://github.com/Firefly-Projects/htmlspec/releases/download/v1.5.0/htmlspec-1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "c75f70e0b625dad1faed3f4eee6941fa8831b70bd0c785cdad2450a9081bb69e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Firefly-Projects/htmlspec/releases/download/v1.5.0/htmlspec-1.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1a727a480d5428c9e13a45155da99eb5c4c06ca01123189b0b1af1e5e3ce54f0"
    end
    on_intel do
      url "https://github.com/Firefly-Projects/htmlspec/releases/download/v1.5.0/htmlspec-1.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3478a9e611d41930ba400b63d8e9659749378c037ae8b3c997a03e17283654a8"
    end
  end

  def install
    bin.install "htmlspec"
    prefix.install "LICENSE", "THIRD-PARTY-LICENSES", "CRATE-LICENSES"
  end

  test do
    assert_match "htmlspec #{version} (", shell_output("#{bin}/htmlspec --version")
  end
end
