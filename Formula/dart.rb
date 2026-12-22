# typed: false
# frozen_string_literal: true

class Dart < Formula
  desc "SDK"
  homepage "https://dart.dev"

  head do
    version "3.15.0-253.0.dev" # dev
    if OS.mac? && Hardware::CPU.intel?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-253.0.dev/sdk/dartsdk-macos-x64-release.zip"
      sha256 "63c2fc853e5f94ffebbfcccf5c4bc54893f6ed2aff583b09b2841eae380fdfae"
    elsif OS.mac? && Hardware::CPU.arm?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-253.0.dev/sdk/dartsdk-macos-arm64-release.zip"
      sha256 "ca6110f729f4e240e01cfd31752738a258fb6099355a5d56322744aa89ab1845"
    elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-253.0.dev/sdk/dartsdk-linux-x64-release.zip"
      sha256 "6b897a90566f2a231b6f9edf9af7d88f92e8f9fd0517c51172f3e87cf3a07a26"
    elsif OS.linux? && Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-253.0.dev/sdk/dartsdk-linux-arm64-release.zip"
        sha256 "ca4fa3cb8834343fefe29119e7e19fb7346897eccabc66d7214b8f83d3051f01"
      else
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-253.0.dev/sdk/dartsdk-linux-arm-release.zip"
        sha256 "6d0e7c104c8a865763c1c1d32ddeaf281676419ffc4954933fd90b08cf5c965c"
      end
    end
  end

  conflicts_with "dart-beta", because: "dart-beta ships the same binaries"
  if OS.mac? && Hardware::CPU.intel?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-macos-x64-release.zip"
    sha256 "3a5bac17aa214cbfa33a0a8ece6152c81a17c39ecb92e1c783c852f6f66fde3c"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-macos-arm64-release.zip"
    sha256 "d2d889b38065b497a713ec766c88c73e2f057a3f47b0217b003e3aadcecbb57f"
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-linux-x64-release.zip"
    sha256 "a3adc63537fd9b84a3cc53bd3efff002f9360afb73ca9da6c43e1295e1b1051c"
  elsif OS.linux? && Hardware::CPU.arm?
    if Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-linux-arm64-release.zip"
      sha256 "7558b59d3e4c1155a18227a57cbeef7d03169037cb56c08a7e09dca0b80bf8f5"
    else
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-linux-arm-release.zip"
      sha256 "2d9b9631fff0ff097062bdfbea1c5bfb90105edbe36ba680663bf80c4998af21"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/dart"
    bin.write_exec_script Dir["#{libexec}/bin/{pub,dart?*}"].select { |f| File.executable?(f) }
  end

  def caveats
    <<~EOS
      Please note the path to the Dart SDK:
        #{opt_libexec}
    EOS
  end

  test do
    (testpath/"sample.dart").write <<~EOS
      void main() {
        print(r"test message");
      }
    EOS

    assert_equal "test message\n", shell_output("#{bin}/dart sample.dart")
  end
end
