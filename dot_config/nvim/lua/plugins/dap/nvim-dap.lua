return {
    "mfussenegger/nvim-dap",
    dependencies = {
         "nvim-treesitter/nvim-treesitter",
        "theHamsta/nvim-dap-virtual-text",
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio",
    },
    
    config = function() 
        local present_dapui, dapui = pcall(require, "dapui")
        local present_dap, dap = pcall(require, "dap")

        --- DAP UI Automatically
        if present_dapui then 
            dap.listeners.before.attach["dapui_config"] = function() dapui.open() end
            dap.listeners.before.launch["dapui_config"] = function() dapui.open() end
            dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
            dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
            dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
        end
        
        --- Enable virtual text
        vim.g.dap_virtual_text = true

        --- DAP Signs and Icons
        vim.fn.sign_define("DapBreakpoint",          { text = "●", texthl = "DiagnosticError" })
        vim.fn.sign_define("DapBreakpointCondition", { text = "●", texthl = "DiagnosticWarn" })
        vim.fn.sign_define("DapLogPoint",            { text = "◆", texthl = "DiagnosticInfo" })
        vim.fn.sign_define("DapStopped",             { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })
        vim.fn.sign_define("DapBreakpointRejected",  { text = "○", texthl = "DiagnosticHint" })
    end,

    keys = {
        { "<leader>db", function() require("dap").toggle_breakpoint() end,                          desc = "Toggle Breakpoint" },
        { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end,  desc = "Conditional Breakpoint" },
        { "<leader>dc", function() require("dap").continue() end,                                   desc = "Continue / Start" },
        { "<leader>di", function() require("dap").step_into() end,                                  desc = "Step Into" },
        { "<leader>do", function() require("dap").step_over() end,                                  desc = "Step Over" },
        { "<leader>dO", function() require("dap").step_out() end,                                   desc = "Step Out" },
        { "<leader>dj", function() require("dap").down() end,                                       desc = "Down" },
        { "<leader>dk", function() require("dap").up() end,                                         desc = "Up" },
        { "<leader>dl", function() require("dap").run_last() end,                                   desc = "Run Last" },
        { "<leader>dr", function() require("dap").repl.toggle() end,                                desc = "Toggle REPL" },
        { "<leader>dt", function() require("dap").terminate() end,                                  desc = "Terminate" },
        { "<leader>du", function() require("dap-view").toggle() end,                                desc = "Toggle DAP View" },
        { "<leader>de", function() require("dap.ui.widgets").hover() end, mode = { "n", "v" },      desc = "Eval / Hover" },
    }
}
