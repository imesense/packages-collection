-- Local imports
local console = require("src.Common.Console")
local filesystem = require("src.Common.Filesystem")
local compression = require("src.Common.Compression")
local repositories = require("src.Common.Repositories")

-- Define module
local recipe = {
    Name = "openssl",
    Vendor = "openssl",
    Version = "3.1.8",
    Revision = "0"
}

function recipe.PrepareFolders()
    console.PrintColor("Creating folders ...", console.Colors.Default)

    filesystem.InitializeTree()

    console.PrintColor("Creating folders done", console.Colors.Green)
end

function recipe.MakeSources()
    recipe.PrepareFolders()

    console.PrintColor("\n" .. "Making sources ...", console.Colors.Default)
    local extension = ".zip"
    local package = recipe.Vendor .. "." .. recipe.Name .. ".v" .. recipe.Version .. extension
    local cache = "cache/Source/" .. recipe.Vendor .. "/"
    if filesystem.Exists(cache .. package) then
        console.PrintColor("Making sources done", console.Colors.Green)
        return
    end

    console.PrintColor("Downloading sources ...", console.Colors.Yellow)
    local url = "https://github.com/openssl/openssl.git"
    local branch = "openssl-" .. recipe.Version
    local temp = "tmp/"
    local repository = temp .. "openssl"
    repositories.CloneRepositoryBranch(url, repository, branch)
    console.PrintColor("Downloading sources done", console.Colors.Green)

    console.PrintColor("Packing sources ...", console.Colors.Yellow)
    compression.PackArchive(repository, package)
    filesystem.MoveFile(temp .. package, cache .. package)
    console.PrintColor("Packing sources done", console.Colors.Green)
    console.PrintColor("Making sources done", console.Colors.Green)
end

function recipe.MakeBinary()
    recipe.MakeSources()

    console.PrintColor("\n" .. "Making binaries ...", console.Colors.Default)
    local extension = ".zip"
    local package = recipe.Vendor .. "." .. recipe.Name .. ".v" .. recipe.Version .. extension
    local cache = "cache/CMake/" .. recipe.Vendor .. "/"
    if filesystem.Exists(cache .. package) then
        console.PrintColor("Making binaries done", console.Colors.Green)
        return
    end

    
end

if arg[1] == "source" then
    recipe.MakeSources()
elseif arg[1] == "binary" and arg[2] ~= nil then
    recipe.MakeBinary()
end

return recipe
