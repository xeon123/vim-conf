local version = '{{ version | strip_prefix "v" }}'
local archive = "https://download.eclipse.org/jdtls/milestones/"
  .. version
  .. "/jdt-language-server-"
  .. version
  .. "-202612071418.tar.gz"

local function download(target, config)
  return {
    target = target,
    config = config,
    files = {
      ["jdtls.tar.gz"] = archive,
      ["lombok.jar"] = "https://projectlombok.org/downloads/lombok.jar",
    },
  }
end

return {
  name = "jdtls",
  description = "Java language server. Requires Java 25 or later.",
  homepage = "https://github.com/eclipse/eclipse.jdt.ls",
  licenses = { "EPL-2.0" },
  languages = { "Java" },
  categories = { "LSP" },
  source = {
    id = "pkg:generic/eclipse/eclipse.jdt.ls@v1.64.0",
    download = {
      download({ "darwin_x64", "darwin_arm64" }, "config_mac/"),
      download("linux", "config_linux/"),
      download("win", "config_win/"),
    },
  },
  schemas = {
    lsp = "vscode:https://raw.githubusercontent.com/redhat-developer/vscode-java/master/package.json",
  },
  bin = { jdtls = "python:bin/jdtls" },
  share = {
    ["jdtls/lombok.jar"] = "lombok.jar",
    ["jdtls/plugins/"] = "plugins/",
    ["jdtls/plugins/org.eclipse.equinox.launcher.jar"] = "plugins/org.eclipse.equinox.launcher_1.8.0.v20260804-1928.jar",
    ["jdtls/config/"] = "{{source.download.config}}",
  },
  neovim = { lspconfig = "jdtls" },
}
