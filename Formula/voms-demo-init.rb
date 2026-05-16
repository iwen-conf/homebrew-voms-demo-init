class VomsDemoInit < Formula
  desc "Generate a VOMS-style full-stack monorepo architecture demo"
  homepage "https://github.com/iwen-conf/voms-demo-init"
  url "https://github.com/iwen-conf/voms-demo-init/releases/download/v0.1.0/voms-demo-init-0.1.0.tgz"
  sha256 "35540a9ac95ca8c73ffd046cfa097a49049cf685e8c6fe35957d41025c1cdad2"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/voms-demo-init.mjs" => "voms-demo-init"
  end

  test do
    system bin/"voms-demo-init", "brew-smoke", "--dir", testpath/"brew-smoke"
    assert_path_exists testpath/"brew-smoke/AGENTS.md"
    assert_path_exists testpath/"brew-smoke/backend/FOLDER_INDEX.md"
    assert_match "Demo architecture commands", shell_output("make -C #{testpath}/brew-smoke help")
  end
end
