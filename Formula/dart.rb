# typed: false
# frozen_string_literal: true

class Dart < Formula
  desc "SDK"
  homepage "https://dart.dev"

  head do
    version "3.15.0-210.0.dev" # dev
    if OS.mac? && Hardware::CPU.intel?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-macos-x64-release.zip"
      sha256 "15a43736b87e435c7b9a442b84c7dc32b2721961d0dd1cef41c84b782adc7f30"
    elsif OS.mac? && Hardware::CPU.arm?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-macos-arm64-release.zip"
      sha256 "81ba224476515229d0647b10b84212dafe7b1b092d6f23a8dbef496e9c26102b"
    elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-linux-x64-release.zip"
      sha256 "e4663d590121d1c4ed33bc77d50a7f74e4aa79113c68366dd3781c8f90ec1bcf"
    elsif OS.linux? && Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-linux-arm64-release.zip"
        sha256 "673f18e8da0ece3315e95f1e12ceb2bbe4e6a1d3fbe82a33d8268f2ef0e3bf0a"
      else
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-linux-arm-release.zip"
        sha256 "8ac872cb2bfacaf0eccac34a556beb8da3abce2d14e4044da53826b87d4864a5"
      end
    end
  end

  conflicts_with "dart-beta", because: "dart-beta ships the same binaries"
  if OS.mac? && Hardware::CPU.intel?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-macos-x64-release.zip"
    sha256 "98a3bd08841337bba469b362f9051f65355bbd82031cbcc7000fccaf4b9c4a56"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-macos-arm64-release.zip"
    sha256 "8f90ada4add20fd8adcccc5655b69f8034429de824f56610d9dc1293ff322f51"
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-linux-x64-release.zip"
    sha256 "182f6749b1e8c5e3dd7befbed531e0ef99b63f6880b4caba99f6719b503d5070"
  elsif OS.linux? && Hardware::CPU.arm?
    if Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-linux-arm64-release.zip"
      sha256 "be4cb7cfdcd6902e470ce964ade174194a6f5bbdff6eab4fc3fe163343088e40"
    else
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-linux-arm-release.zip"
      sha256 "ccdb79e8c7dbee7abbed2b89c273b4a31404e25e815be7a32a452a754d8053fe"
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
