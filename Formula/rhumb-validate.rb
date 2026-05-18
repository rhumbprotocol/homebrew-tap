# typed: false
# frozen_string_literal: true

class RhumbValidate < Formula
  desc "Conformance validator for the Rhumb Workflow Protocol (RWP)"
  homepage "https://rhumbprotocol.dev"
  license "Apache-2.0"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rhumbprotocol/specs/releases/download/v0.1.0/rhumb-validate-macos-aarch64.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/rhumbprotocol/specs/releases/download/v0.1.0/rhumb-validate-macos-x86_64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rhumbprotocol/specs/releases/download/v0.1.0/rhumb-validate-linux-aarch64.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/rhumbprotocol/specs/releases/download/v0.1.0/rhumb-validate-linux-x86_64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  def install
    bin.install "rhumb-validate"
  end

  test do
    assert_match "rhumb-validate", shell_output("#{bin}/rhumb-validate --version")
  end
end
