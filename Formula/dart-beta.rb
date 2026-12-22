# typed: false
# frozen_string_literal: true

class DartBeta < Formula
  desc "Beta SDK"
  homepage "https://dart.dev"
  version "3.15.0-235.2.beta" # beta

  conflicts_with "dart", because: "dart ships the same binaries"
  if OS.mac? && Hardware::CPU.intel?
    url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.2.beta/sdk/dartsdk-macos-x64-release.zip"
    sha256 "bda47fe7c152f636a21c9803eb1ac854c5a6dd787b3ab3f28bbd21a469174acf"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.2.beta/sdk/dartsdk-macos-arm64-release.zip"
    sha256 "9bca99eba8a75b068d4b5c40ad7c0042d9e90cc4365b44ef1deae94264c6b8c7"
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.2.beta/sdk/dartsdk-linux-x64-release.zip"
    sha256 "d3bf1274ce15c95b141d7bf9f7f94c07805b666a86807f14bf1eae13d55836f2"
  elsif OS.linux? && Hardware::CPU.arm?
    if Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.2.beta/sdk/dartsdk-linux-arm64-release.zip"
      sha256 "705deb1aef645ad49d3811d08964fd81c21aa4d2882e97e032e4368b89ce794c"
    else
      url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.2.beta/sdk/dartsdk-linux-arm-release.zip"
      sha256 "bc9dd275f804468d6b99fcab8bb5fb8d5df8e11bf3ea705f57cd6dc57566c1f9"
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
