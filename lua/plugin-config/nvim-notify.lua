local status, notify = pcall(require, "notify")
if not status then
  vim.notify("没有找到 nvim-notify")
  return
end

-- nvim-notify 当前版本在 nvim 0.9.x 下有兼容性问题，保留内置 notify。
if vim.fn.has("nvim-0.10") == 0 then
  return
end

notify.setup({
  stages = "static",
  timeout = 5000,
})
vim.notify = notify
