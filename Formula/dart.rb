# typed: false
# frozen_string_literal: true

class Dart < Formula
  desc "SDK"
  homepage "https://dart.dev"

  head do
    version "3.15.0-190.0.dev" # dev
    if OS.mac? && Hardware::CPU.intel?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-190.0.dev/sdk/dartsdk-macos-x64-release.zip"
      sha256 "007cdfd6338d38d238f224dcf45cc096b2248a8a71f72e0c6bb48e2a69f4a2ae"
    elsif OS.mac? && Hardware::CPU.arm?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-190.0.dev/sdk/dartsdk-macos-arm64-release.zip"
      sha256 "f75a479bd6f0e4227e33e72834d3f1c73d660d64a4587eab76cfe7b730ceb51a"
    elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-190.0.dev/sdk/dartsdk-linux-x64-release.zip"
      sha256 "eda08d7ab98320a406b81a61e395a768255ffa14066512f9de2892cee6313045"
    elsif OS.linux? && Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-190.0.dev/sdk/dartsdk-linux-arm64-release.zip"
        sha256 "b71429d82ec25013aeb693bd42e74fd31a11abb7fd11550968e873f6211154f7"
      else
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-190.0.dev/sdk/dartsdk-linux-arm-release.zip"
        sha256 "d014c38dbd4d18dda339305225b14323b9869b317c85fabb9c1e80c20e9ce96e"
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
