local opts = {
  picker = { enabled = true },
  input = { enabled = true },
  dashboard = {
    enabled = true,
    width = 80,
    preset = {
      header = [[
                                                                         
                                              ⣿                         
       ⣿████⣿ ⣿██████⣿           ⣿█████⣿      ⣿██⣿                       
      ⣿██████⣿⣿█████⣿             ⣿█████⣿ ⣿                             
      ⣿███████⣿⣿██⣿ ⣿████████⣿⣿███⣿⣿█████⣿███ ███⣿   ⣿███⣿████⣿████⣿    
     ⣿█⣿⣿████████⣿  ⣿███⣿    ⣿█████⣿⣿████████ █████ █████⣿████⣿█████    
    ⣿███⣿⣿██████⣿ ⣿████████⣿⣿██⣿ ⣿██⣿⣿███████ █████ █████ ████ █████    
  ⣿██████⣿⣿█████⣿ ⣿███⣿    ⣿███⣿ ⣿███⣿⣿██████ █████ █████ ████ █████⣿   
 ⣿██████⣿  ⣿███⣿⣿█████████⣿⣿█████████⣿ ⣿████⣿ █████ █████ ████ ██████⣿  
                                                                         
        ]],
    },
    sections = {
      { section = 'header' },
      { section = 'keys', gap = 1, padding = 1 },
      { section = 'recent_files', limit = 5, padding = 1 },
      { section = 'startup' },
      {
        footer = 'NVIM v' .. tostring(vim.version()),
        padding = 1,
      },
    },
  },
  notifier = { enabled = true },
  indent = { enabled = true },
  bigfile = { enabled = true },
  words = { enabled = true },
  scroll = { enabled = true },
  image = {
    enabled = true,
    doc = { enabled = false },
  },
}

require('snacks').setup(opts)
