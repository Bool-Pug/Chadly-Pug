return {
  "CRAG666/code_runner.nvim",
  cmd = { "RunCode", "RunFile", "RunProject", "RunClose", "CRFiletype", "CRProjects" },
  keys = {
    {
      mode = "n",
      "<leader>rc",
      ":RunCode<CR>",
      { noremap = true, silent = false },
      desc = "Run Code",
    },
    {
      mode = "n",
      "<leader>rf",
      ":RunFile<CR>",
      { noremap = true, silent = false },
      desc = "Run File",
    },
    {
      mode = "n",
      "<leader>rp",
      ":RunProject<CR>",
      { noremap = true, silent = false },
      desc = "Run Project",
    },
  },
  opts = {
    mode = "tab",
    focus = true,
    better_term = { clean = true },
    filetype = {
      java = {
        "cd $dir &&",
        "javac $fileName &&",
        "java $fileNameWithoutExt",
      },
      python = "python3 -u",
      typescript = "deno run",
      rust = {
        "cd $dir &&",
        "rustc $fileName &&",
        "$dir/$fileNameWithoutExt",
      },
      c = "cd $dir && gcc $fileName -o /tmp/$fileNameWithoutExt && /tmp/$fileNameWithoutExt",
    },
  },
}
