class Maximilian < Formula
  desc "Command-line coding agent that runs tools in a loop"
  homepage "https://github.com/indiebrain/maximilian"
  url "https://github.com/indiebrain/maximilian/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "aeca728d71210fe28e7553918826cec6717df6e9ba84f3ed597207c5e966dc71"
  license "MIT"

  depends_on "ruby"

  # ratatui_ruby publishes prebuilt native extensions only for these platforms.
  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  resource "rake-compiler-dock" do
    url "https://rubygems.org/downloads/rake-compiler-dock-1.12.0.gem"
    sha256 "f13205c2738f3d2053afcd03491a9e4541b22a59a0bfc53fc8bc883bd8188023"
  end

  resource "rb_sys" do
    url "https://rubygems.org/downloads/rb_sys-0.9.130.gem"
    sha256 "7d486d99c1da02635515deaf9860fc5aea90bb4ab2589b2deec7fdc7d3548615"
  end

  resource "rexml" do
    url "https://rubygems.org/downloads/rexml-3.4.4.gem"
    sha256 "19e0a2c3425dfbf2d4fc1189747bdb2f849b6c5e74180401b15734bc97b5d142"
  end

  resource "toml-rb" do
    url "https://rubygems.org/downloads/toml-rb-6.0.0.gem"
    sha256 "35db853da1befde1cf49b0d0c61e50368ddb3ae1cde64d8f85267e500304127b"
  end

  resource "ratatui_ruby" do
    on_macos do
      url "https://rubygems.org/downloads/ratatui_ruby-1.5.2-arm64-darwin.gem"
      sha256 "4f61e09ec6a81c5cc557b9b17fd78a4f99974017562c7275bee06a49af3f5cf6"
    end

    on_linux do
      url "https://rubygems.org/downloads/ratatui_ruby-1.5.2-x86_64-linux.gem"
      sha256 "b582d1e763bbb10b51a4e399bfe7e37995bcf76075dda47ae26deb6d38ab8dc1"
    end
  end

  def install
    gem = formula_opt_bin("ruby")/"gem"
    ENV["GEM_HOME"] = libexec
    resources.each do |r|
      system gem, "install", r.cached_download, "--ignore-dependencies",
             "--no-document", "--install-dir", libexec
    end
    system gem, "build", "maximilian.gemspec"
    system gem, "install", "--ignore-dependencies", "--no-document",
           "--install-dir", libexec, "maximilian-#{version}.gem"
    bin.install libexec/"bin/maximilian"
    bin.env_script_all_files(libexec/"bin", GEM_HOME: ENV["GEM_HOME"])
  end

  test do
    assert_match "Goodbye!", pipe_output("#{bin}/maximilian --cli", "exit\n")
  end
end
