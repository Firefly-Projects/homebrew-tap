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
      url "https://github.com/Firefly-Projects/htmlspec/releases/download/v1.6.0/htmlspec-1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "08716c9e18b9f678cedfc04b0e2a632b445bf61e9d8f1559bb4cf0b49b8f4c85"
    end
    on_intel do
      url "https://github.com/Firefly-Projects/htmlspec/releases/download/v1.6.0/htmlspec-1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "f4257aa2737aac32b893fc4d36c64d78b55ced450452cd3136159ccd23bbbb9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Firefly-Projects/htmlspec/releases/download/v1.6.0/htmlspec-1.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "66a4a3a55ae6d6c3068fac1ff46ee080e9c38cd8f95b0b60002f221b14963bc1"
    end
    on_intel do
      url "https://github.com/Firefly-Projects/htmlspec/releases/download/v1.6.0/htmlspec-1.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ea84ecdf25ad43c93a348f11429106a14d1888f17c00f438c112fc3777d72f15"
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
