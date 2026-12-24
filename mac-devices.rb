# typed: strict
# frozen_string_literal: true

# Homebrew formula for the mac-devices command-line tool.
class MacDevices < Formula
  desc "List physical and virtual devices, such as cameras, disks and displays"
  homepage "https://github.com/jftuga/mac-devices"
  url "https://github.com/jftuga/mac-devices/releases/download/v0.2.0/mac-devices_v0.2.0.tar.xz"
  version "0.2.0"
  sha256 "f963ae99ab47ad7f3c1a667062f4a774be8ff5258182531232204779be3df6a0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "mac-devices"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mac-devices --version")
  end
end
