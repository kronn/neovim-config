local ai_strategy = {
	-- name = "ollama",
	-- model = "qwen3-coder",
	name = "gemini",
	model = "gemini-2.5-pro",
}

return {
	{ -- code companion https://codecompanion.olimorris.dev
		"olimorris/codecompanion.nvim",
		cmd = {
			"CodeCompanion",
			"CodeCompanionActions",
			"CodeCompanionChat",
			"CodeCompanionCmd",
			"MCPHub",
		},
		opts = {
			adapters = {
				http = {
					openrouter = function()
						return require("codecompanion.adapters").extend("openai_compatible", {
							env = {
								url = "https://openrouter.ai/api",
								chat_url = "/v1/chat/completions",
							},
							schema = {
								model = {
									default = "qwen/qwen3-coder:free",
								},
							},
						})
					end,
				},
			},
			strategies = {
				chat = { adapter = ai_strategy },
				inline = { adapter = ai_strategy },
				cmd = { adapter = ai_strategy },
			},
			extensions = {
				mcphub = {
					callback = "mcphub.extensions.codecompanion",
					opts = {
						-- MCP Tools
						make_tools = true, -- Make individual tools (@server__tool) and server groups (@server) from MCP servers
						show_server_tools_in_chat = true, -- Show individual tools in chat completion (when make_tools=true)
						add_mcp_prefix_to_tool_names = false, -- Add mcp__ prefix (e.g `@mcp__github`, `@mcp__neovim__list_issues`)
						show_result_in_chat = true, -- Show tool results directly in chat buffer
						format_tool = nil, -- function(tool_name:string, tool: CodeCompanion.Agent.Tool) : string Function to format tool names to show in the chat buffer
						-- MCP Resources
						make_vars = true, -- Convert MCP resources to #variables for prompts
						-- MCP Prompts
						make_slash_commands = true, -- Add MCP prompts as /slash commands

						-- Web search tool configuration
						tools = {
							websearch = {
								-- Specify domains to search in
								domains = {
									"github.com",
									"stackoverflow.com",
									"developer.mozilla.org",
									"neovim.io",
									"vimhelp.org",
									"wikipedia.org",
									"duckduckgo.com",
								},
								-- -- Additional configuration options
								-- search_type = "web", -- or "images", "news", etc.
								-- max_results = 5,
								-- safe_search = "moderate", -- or "strict", "off"
							},
						},
					},
				},
				spinner = {},
				-- custom_instructions = {},
			},
		},

		dependencies = {
			"nvim-lua/plenary.nvim",
			"franco-ruggeri/codecompanion-spinner.nvim", -- minimal inline feedback
			-- "dyamon/codecompanion-filewise.nvim", -- more automated rule/AGENTS.md lookup

			{ -- MCP Hub -- manage and integrate mcps
				"ravitemer/mcphub.nvim",
				dependencies = {
					"nvim-lua/plenary.nvim",
				},
				build = "npm install -g mcp-hub@latest", -- Installs `mcp-hub` node binary globally, needs nodejs >= 18
				config = function()
					-- ~/.config/mcphub/servers.json
					require("mcphub").setup()
				end,
			},
		},
		init = function()
			local progress = require("fidget.progress")

			local FidgetSpinner = {}

			function FidgetSpinner:init()
				local group = vim.api.nvim_create_augroup("CodeCompanionFidgetHooks", {})

				vim.api.nvim_create_autocmd({ "User" }, {
					pattern = "CodeCompanionRequestStarted",
					group = group,
					callback = function(request)
						local handle = FidgetSpinner:create_progress_handle(request)
						FidgetSpinner:store_progress_handle(request.data.id, handle)
					end,
				})

				vim.api.nvim_create_autocmd({ "User" }, {
					pattern = "CodeCompanionRequestFinished",
					group = group,
					callback = function(request)
						local handle = FidgetSpinner:pop_progress_handle(request.data.id)
						if handle then
							FidgetSpinner:report_exit_status(handle, request)
							handle:finish()
						end
					end,
				})
			end

			FidgetSpinner.handles = {}

			function FidgetSpinner:store_progress_handle(id, handle)
				FidgetSpinner.handles[id] = handle
			end

			function FidgetSpinner:pop_progress_handle(id)
				local handle = FidgetSpinner.handles[id]
				FidgetSpinner.handles[id] = nil
				return handle
			end

			function FidgetSpinner:create_progress_handle(request)
				return progress.handle.create({
					title = " Requesting assistance (" .. request.data.strategy .. ")",
					message = "In progress...",
					lsp_client = {
						name = FidgetSpinner:llm_role_title(request.data.adapter),
					},
				})
			end

			function FidgetSpinner:llm_role_title(adapter)
				local parts = {}
				table.insert(parts, adapter.formatted_name)
				if adapter.model and adapter.model ~= "" then
					table.insert(parts, "(" .. adapter.model .. ")")
				end
				return table.concat(parts, " ")
			end

			function FidgetSpinner:report_exit_status(handle, request)
				if request.data.status == "success" then
					handle.message = "Completed"
				elseif request.data.status == "error" then
					handle.message = " Error"
				else
					handle.message = "󰜺 Cancelled"
				end
			end

			FidgetSpinner:init()
		end,
	},
}
