cask "glb-quicklook" do
  version "1.0.0"
  sha256 "5e08dfa768f3fa12f2ee613047cadcb4f41c039e6b331b36061819a7d20832aa"

  url "https://github.com/byunkyungmin/glb-quicklook/releases/download/v#{version}/GLBQuickLook.zip"
  name "GLB Quick Look"
  desc "Quick Look extension for GLB (glTF Binary) 3D files"
  homepage "https://github.com/byunkyungmin/glb-quicklook"

  app "GLBQuickLook.app"

  postflight do
    system_command "/usr/bin/pluginkit",
                   args: ["-e", "use", "-i", "com.byunkyungmin.GLBQuickLook.PreviewExtension"]
  end

  zap trash: [
    "~/Applications/GLBQuickLook.app",
  ]
end
