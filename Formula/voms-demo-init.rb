class VomsDemoInit < Formula
  desc "Generate a VOMS-style full-stack monorepo architecture demo"
  homepage "https://github.com/iwen-conf/voms-demo-init"
  url "https://github.com/iwen-conf/voms-demo-init/releases/download/v0.5.0/voms-demo-init-0.5.0.tgz"
  sha256 "9b989adeb37b3823e0996d440361d405938293fe2ec48630bac8acf61828b27e"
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
