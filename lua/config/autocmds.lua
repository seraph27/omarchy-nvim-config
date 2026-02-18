-- Competitive programming template auto-insertion
local templates = {
  { "*/projecteuler/*.py", "py_template.py" },
  { "*/codeforces/*.cpp", "codeforces.cpp" },
  { "*/cses/*.cpp", "mintemplate.cpp" },
  { "*/atcoder/*.cpp", "atcoder.cpp" },
  { "*/zj/*.cpp", "mintemplate.cpp" },
  { "*/qoj/*.cpp", "mintemplate.cpp" },
  { "*/usaco/*.cpp", "codeforces.cpp" },
  { "*/codeforces/*.rs", "rust_template.rs" },
  { "*/cses/*.rs", "rust_template.rs" },
  { "*/atcoder/*.rs", "rust_template.rs" },
  { "*/zj/*.rs", "rust_template.rs" },
  { "*/qoj/*.rs", "rust_template.rs" },
  { "*/usaco/*.rs", "rust_template.rs" },
}

local group = vim.api.nvim_create_augroup("cp-templates", { clear = true })
local base = "~/Documents/GitHub/competitve-programming/templates/"

for _, t in ipairs(templates) do
  vim.api.nvim_create_autocmd("BufNewFile", {
    group = group,
    pattern = t[1],
    command = "0r " .. base .. t[2],
  })
end

-- Auto-close empty buffers after CompetiTest receives problems
vim.api.nvim_create_autocmd("User", {
  pattern = "CompetiTestReceive",
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_get_name(buf) == "" then
        local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
        if #lines == 1 and lines[1] == "" then
          vim.api.nvim_buf_delete(buf, { force = true })
        end
      end
    end
  end,
})
