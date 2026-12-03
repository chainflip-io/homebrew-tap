class CfGov < Formula
  desc "Chainflip governance transaction submission tool"
  homepage "https://github.com/chainflip-io/cf-gov-js"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chainflip-io/homebrew-tap/releases/download/cf-gov-v#{version}/cf-gov-darwin-arm64"
      sha256 "36ac7af97c53dcebf0a1b2aa41b14969ae8c425602c0d30acd907210a342f2df"
    end
    on_intel do
      url "https://github.com/chainflip-io/homebrew-tap/releases/download/cf-gov-v#{version}/cf-gov-darwin-x64"
      sha256 "e9aa2396bb0ce2f338785764afebca52e3f34a50af3c7c39cea12923db66f1f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chainflip-io/homebrew-tap/releases/download/cf-gov-v#{version}/cf-gov-linux-arm64"
      sha256 "8d6ad861668e73ee89b59d612a2748934a161de275431a67d8a361d832d633ef"
    end
    on_intel do
      url "https://github.com/chainflip-io/homebrew-tap/releases/download/cf-gov-v#{version}/cf-gov-linux-x64"
      sha256 "2d68a6c79d1115c3dad8650f4d5445648d35e2760cc1eede158b34f3cbaf4f4a"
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
