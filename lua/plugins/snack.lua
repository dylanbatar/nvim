return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
	bigfile = { enabled = true },
	explorer = { enabled = true },
	picker = { 
	    enabled = true,
	    sources = { 
		explorer = {
		    layout = { layout = { 
			position = "right"
		    }
		}
	    }
	}
    },
    scope = { enabled = true },
    words = { enabled = true },
    dashboard = { enabled = false }, -- dashboard del inicio cuando abres nvim
    notifier = { enabled = false }, -- notificaciones en modo de popups
    indent = { enabled = false }, -- linea que te dice el scope donde estas
    statuscolumn = { enabled = true }, -- le pone iconos extras a la columna de los numeros
},
    keys = {
	{ "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
	{ "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
	{ "<leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
	{ "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
	{ "<leader>e", function() Snacks.explorer() end, desc = "File Explorer" },
    }
} 
