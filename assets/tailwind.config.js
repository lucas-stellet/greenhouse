// tailwind.config.js
const plugin = require("tailwindcss/plugin")
const fs = require("fs")
const path = require("path")

module.exports = {
    content: [
        "./js/**/*.js",
        "../lib/hexafarms_web.ex",
        "../lib/hexafarms_web/**/*.*ex"
    ],
    theme: {
        extend: {
            colors: {
                brand: "#10b981", // green-500
            }
        },
    },
    plugins: [
        require("@tailwindcss/forms"),
        require("daisyui"),

        // Allows prefixing tailwind classes with LiveView classes
        plugin(({ addVariant }) => addVariant("phx-no-feedback", [".phx-no-feedback&", ".phx-no-feedback &"])),
        plugin(({ addVariant }) => addVariant("phx-click-loading", [".phx-click-loading&", ".phx-click-loading &"])),
        plugin(({ addVariant }) => addVariant("phx-submit-loading", [".phx-submit-loading&", ".phx-submit-loading &"])),
        plugin(({ addVariant }) => addVariant("phx-change-loading", [".phx-change-loading&", ".phx-change-loading &"])),

        // Custom animations plugin
        plugin(function ({ addUtilities }) {
            addUtilities({
                '.animate-fade-in': {
                    animation: 'fadeIn 0.5s ease-out forwards',
                },
                '.animate-fade-in-delay-1': {
                    animation: 'fadeIn 0.5s ease-out 0.1s forwards',
                    opacity: '0',
                },
                '.animate-fade-in-delay-2': {
                    animation: 'fadeIn 0.5s ease-out 0.2s forwards',
                    opacity: '0',
                },
                '.animate-fade-in-delay-3': {
                    animation: 'fadeIn 0.5s ease-out 0.3s forwards',
                    opacity: '0',
                },
                '.animate-fade-in-delay-4': {
                    animation: 'fadeIn 0.5s ease-out 0.4s forwards',
                    opacity: '0',
                },
            })
        }),
    ],

    // DaisyUI Configuration
    daisyui: {
        themes: [
            {
                greenhouse: {
                    "primary": "#10b981",     // green-500
                    "secondary": "#3b82f6",   // blue-500
                    "accent": "#f59e0b",      // amber-500
                    "neutral": "#374151",     // gray-700
                    "base-100": "#ffffff",    // white
                    "base-200": "#f3f4f6",    // gray-100
                    "base-300": "#e5e7eb",    // gray-200
                    "info": "#0ea5e9",        // sky-500
                    "success": "#10b981",     // green-500
                    "warning": "#f59e0b",     // amber-500
                    "error": "#ef4444",       // red-500
                },
            },
        ],
        darkTheme: false, // Disable dark mode
        base: true,
        styled: true,
        utils: true,
        logs: false,
    },
}