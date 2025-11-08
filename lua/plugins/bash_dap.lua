return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "theHamsta/nvim-dap-virtual-text",
  },
  config = function()
    local dap = require("dap")

    local mason_path = vim.fn.stdpath("data") .. "/mason"

    local bash_debug_adapter_bin = mason_path .. "/bin/bash-debug-adapter"
    local bashdb_dir = mason_path .. "/packages/bash-debug-adapter/extension/bashdb_dir"

    if vim.fn.executable(bash_debug_adapter_bin) == 0 then
      vim.notify(
        "bash-debug-adapter not found. Please install it via :MasonInstall bash-debug-adapter",
        vim.log.levels.WARN
      )
      return
    end

    dap.adapters.sh = {
      type = "executable",
      command = bash_debug_adapter_bin,
    }

    dap.configurations.sh = {
      {
        name = "Launch Bash debugger",
        type = "sh",
        request = "launch",
        program = "${file}",
        cwd = "${fileDirname}",
        pathBashdb = bashdb_dir .. "/bashdb",
        pathBashdbLib = bashdb_dir,
        pathBash = "bash",
        pathCat = "cat",
        pathMkfifo = "mkfifo",
        pathPkill = "pkill",
        env = {},
        args = {},
      },
    }
  end,
}
