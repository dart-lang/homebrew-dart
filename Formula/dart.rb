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
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.2/sdk/dartsdk-macos-x64-release.zip"
    sha256 "eb37b6d684a37c605f9483439fc05c16197f8a16d2c746ba11e1b5ac8d3b5dba"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.2/sdk/dartsdk-macos-arm64-release.zip"
    sha256 "2d8893eacca70a7bdfdad82be71de5b8a36db6fbd2f05fd04011f4c7b7162679"
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.2/sdk/dartsdk-linux-x64-release.zip"
    sha256 "0cd47a07ebb8dc45d97ad8451448c08db545441005b4592773441e58640acd61"
  elsif OS.linux? && Hardware::CPU.arm?
    if Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.2/sdk/dartsdk-linux-arm64-release.zip"
      sha256 "f650677bdd7686bf8bc56932b57e21983a570f327a3c089a24a3e8a62b22eb53"
    else
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.2/sdk/dartsdk-linux-arm-release.zip"
      sha256 "c73143e0248e680fce15af97da8e51ad9aa05e49017b2ab1e7dcfa6106b6cc85"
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
