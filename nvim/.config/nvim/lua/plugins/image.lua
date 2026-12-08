return {
    {
        "3rd/image.nvim",
        opts = {
            backend = "kitty",
            processor = "magick_cli",

            integrations = {
                markdown = {
                    enabled = true,
                    download_remote_images = true,
                    clear_in_insert_mode = false,
                    only_render_image_at_cursor = false,
                    filetypes = { "markdown", "vimwiki" },
                },
            },

            max_width = 80,
            max_height = 30,
            window_overlap_clear_enabled = false,
        },
    },
}
