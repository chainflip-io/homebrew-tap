class CfGov < Formula
  desc "Chainflip governance transaction submission tool"
  homepage "https://github.com/chainflip-io/cf-gov-js"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chainflip-io/homebrew-tap/releases/download/cf-gov-v#{version}/cf-gov-darwin-arm64"
      sha256 "7e8b87aa7e8f6bed549ca8bf27141fd7a67962eeb5521ef392b0ddfb7de0978d"
    end
    on_intel do
      url "https://github.com/chainflip-io/homebrew-tap/releases/download/cf-gov-v#{version}/cf-gov-darwin-x64"
      sha256 "baf188f9cb921be49aded838a47e3b21cf234b8226cd7f3b5f9ca4c20382c637"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chainflip-io/homebrew-tap/releases/download/cf-gov-v#{version}/cf-gov-linux-arm64"
      sha256 "b84c6df559cf8109fd2eee55c400aebcc15881317c1fd701f560cb2c7b92b002"
    end
    on_intel do
      url "https://github.com/chainflip-io/homebrew-tap/releases/download/cf-gov-v#{version}/cf-gov-linux-x64"
      sha256 "1bba622f7e225559c1a9505409663ce50d40c01df6feae633a9796cd107aa3fb"
    end
  end

  def install
    binary_name = "cf-gov-darwin-arm64"  # Default, overridden by conditionals

    on_macos do
      on_arm { binary_name = "cf-gov-darwin-arm64" }
      on_intel { binary_name = "cf-gov-darwin-x64" }
    end
    on_linux do
      on_arm { binary_name = "cf-gov-linux-arm64" }
      on_intel { binary_name = "cf-gov-linux-x64" }
    end

    bin.install binary_name => "cf-gov"
  end

  def caveats
    <<~EOS
      cf-gov is a tool for submitting and approving Chainflip governance
      proposals. Consider installing cf-trezor-signer too.

      Quick start:
        cf-gov config --chain=berghain   # Set up local config
        cf-gov approve --chain=b         # Get a list of proposals and optionally approve
    EOS
  end

  test do
    system "#{bin}/cf-gov", "--help"
  end
end
