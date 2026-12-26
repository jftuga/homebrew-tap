# typed: strict
# frozen_string_literal: true

# Homebrew formula for the mac-devices command-line tool.
class MacDevices < Formula
  desc "List physical and virtual devices, such as cameras, disks and displays"
  homepage "https://github.com/jftuga/mac-devices"
  url "https://github.com/jftuga/mac-devices/releases/download/v0.4.2/mac-devices_v0.4.2.tar.xz"
  version "0.4.2"
  sha256 "b9ef9d6770d78e0eb8b4068bb9e24856f231f2c2ebbf4b8c185e05c4922bc6dd"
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
