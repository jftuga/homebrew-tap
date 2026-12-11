# typed: true
# frozen_string_literal: true

# Homebrew formula for the audiorec command-line recorder.
class MacAudioRecorder < Formula
  desc "Record macOS system audio and microphone to separate tracks"
  homepage "https://github.com/jftuga/mac-audio-recorder"
  url "https://github.com/jftuga/mac-audio-recorder/releases/download/v1.1.1/mac-audio-recorder_v1.1.1.tar.xz"
  version "1.1.1"
  sha256 "0efbd2a26a0dd2165cfded48f8518b1431eafdb644db4acb96e21926683be132"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "audiorec"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/audiorec --version")
  end
end
