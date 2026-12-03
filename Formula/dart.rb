# typed: false
# frozen_string_literal: true

class Dart < Formula
  desc "SDK"
  homepage "https://dart.dev"

  head do
    version "3.15.0-196.0.dev" # dev
    if OS.mac? && Hardware::CPU.intel?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-196.0.dev/sdk/dartsdk-macos-x64-release.zip"
      sha256 "80115ce6652e9a313579ecd0d3a210ca8b6a3192055dc094bdd06d5cb1cfb9ef"
    elsif OS.mac? && Hardware::CPU.arm?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-196.0.dev/sdk/dartsdk-macos-arm64-release.zip"
      sha256 "14c9aff6a74aedf114f0d0873aebed036d42e804e3bad76617d419785b043487"
    elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-196.0.dev/sdk/dartsdk-linux-x64-release.zip"
      sha256 "5d96a4d1fd20b072197e9bdaaa2e8e32baa6b3acc56965aa8d7979335a527452"
    elsif OS.linux? && Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-196.0.dev/sdk/dartsdk-linux-arm64-release.zip"
        sha256 "4e917e41913b922d89d92ebda6685c8395267a133a495e5dcc808d0db8b64ca3"
      else
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-196.0.dev/sdk/dartsdk-linux-arm-release.zip"
        sha256 "6991fb72b9f05a72622fb3bcbae192c775b4f8e8845f84c56ad283f3fa28b1d5"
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
