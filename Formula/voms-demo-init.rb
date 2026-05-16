class VomsDemoInit < Formula
  desc "Generate a VOMS-style full-stack monorepo architecture demo"
  homepage "https://github.com/iwen-conf/voms-demo-init"
  url "https://github.com/iwen-conf/voms-demo-init/releases/download/v0.4.0/voms-demo-init-0.4.0.tgz"
  sha256 "14ebdd7db6d784dc46773cfda469cd355f4f75c0ec6cb7963e1953cf90862592"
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
