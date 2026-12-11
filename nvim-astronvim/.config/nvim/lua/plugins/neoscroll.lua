return {
  "karb94/neoscroll.nvim",
  opts = {
    -- Only enable specific mappings (remove any you don't want animated)
    mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "<C-e>", "<C-y>", "zz" },
    -- Make animations faster (0.5 = twice as fast, 2.0 = twice as slow)
    duration_multiplier = 0.75,
    -- Animation curve: "linear", "quadratic", "cubic", "quartic", "quintic", "circular", "sine"
    easing = "quadratic",
    -- Stop scrolling when hitting the end of the file
    stop_eof = true,
  },
}
