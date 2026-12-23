-- Local imports
local console = require("src.Common.Console")
local network = require("src.Common.Network")
local filesystem = require("src.Common.Filesystem")
local compression = require("src.Common.Compression")
local repositories = require("src.Common.Repositories")

-- Recipe module
local recipe = {
    Name = "lua"
}

-- Package information
local package = {
    Name = "lua",
    Vendor = "lua",
    Version = "5.1.5"
}

function recipe.PrepareFolders()
    console.PrintColor("Creating folders...", console.Colors.Default)

    filesystem.InitializeTree()
    filesystem.CreateFolder("cache/Https/" .. package.Vendor)
    filesystem.CreateFolder("cache/Source/" .. package.Vendor)

    console.PrintColor("Folders created" .. "\n", console.Colors.Green)
end

local function DownloadSources()
    local sourceArchive = "lua-" .. package.Version .. ".tar.gz"
    local httpsCache = "cache/Https/" .. package.Vendor .. "/"
    if filesystem.Exists(httpsCache .. sourceArchive) then
        return
    end

    console.PrintColor("Downloading Lua...", console.Colors.Yellow)

    local sourceUrl = "https://www.lua.org/ftp/" .. sourceArchive
    local tempFolder = "tmp/"
    network.DownloadFile(sourceUrl, tempFolder .. sourceArchive)
    console.PrintColor("Sources downloaded", console.Colors.Green)

    filesystem.MoveFile(tempFolder .. sourceArchive, httpsCache .. sourceArchive)
end

local function PackSources()
    local sourceExtension = ".zip"
    local sourcePackage = package.Vendor .. "." .. package.Name .. ".v" .. package.Version .. sourceExtension
    local sourceCache = "cache/Source/" .. package.Vendor .. "/"
    if filesystem.Exists(sourceCache .. sourcePackage) then
        return
    end

    local sourceArchiveName = "lua-" .. package.Version
    local sourceArchive1 = sourceArchiveName .. ".tar.gz"
    local sourceArchive2 = sourceArchiveName .. ".tar"
    local httpsCache = "cache/Https/" .. package.Vendor .. "/"
    local tempFolder = "tmp/"
    compression.UnpackArchive(httpsCache .. sourceArchive1, tempFolder)
    compression.UnpackArchive(tempFolder .. sourceArchive2, tempFolder)
    filesystem.DeleteFile(tempFolder .. sourceArchive2)

    local repository = tempFolder .. sourceArchiveName
    repositories.InitializeRepository(repository)
    repositories.CreateCommit(repository, "Initial commit")

    local patchFolder = filesystem.CurrentFolder .. "/pkg/" .. package.Vendor .. "/" .. package.Name .. "/" .. package.Version .. "/patch/"
    repositories.ApplyPatch(repository, patchFolder .. "0001-Add-CMake-project-for-Lua.patch")
    repositories.ApplyPatch(repository, patchFolder .. "0002-Fix-linking-on-macOS.patch")
    repositories.ApplyPatch(repository, patchFolder .. "0003-Fix-Lua-native-modules-paths-for-macOS.patch")

    filesystem.DeleteFolder(repository .. "/.git")
    
end

function recipe.MakeSources()
    recipe.PrepareFolders()

    console.PrintColor("Packing sources...", console.Colors.Default)

    DownloadSources()
    PackSources()

    console.PrintColor("Sources packed", console.Colors.Green)
end

if arg[1] == "source" then
    recipe.MakeSources()
end

return recipe
