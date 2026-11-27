return {
  {
    "erichlf/devcontainer-cli.nvim",
    dependencies = { "akinsho/toggleterm.nvim" },
    keys = {
      { "<leader>du", "<cmd>DevcontainerUp<cr>", desc = "Devcontainer Up" },
      { "<leader>dc", "<cmd>DevcontainerConnect<cr>", desc = "Devcontainer Connect" },
      { "<leader>dd", "<cmd>DevcontainerDown<cr>", desc = "Devcontainer Down" },
      { "<leader>de", "<cmd>DevcontainerExec<cr>", desc = "Devcontainer Exec" },
      { "<leader>dt", "<cmd>DevContainerToggle<cr>", desc = "Devcontainer Toggle" },
    },
    config = function()
      require("devcontainer-cli").setup({
        interactive = false,
        toplevel = true,
        remove_existing_container = false,
        shell = "bash",
        nvim_binary = "nvim",
        console_level = "info",
      })
    end,
  },
}
