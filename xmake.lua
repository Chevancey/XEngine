set_project("XEngine")

add_rules("mode.debug", "mode.release")

add_requires("chipmunk2d", "entt", "fmt", "libsdl", "libsdl_image", "lz4", "nlohmann_json")
add_requires("imgui", { configs = { sdl2 = true }})
add_requires("openal-soft", "dr_wav", "glew", "libsndfile")

set_allowedarchs("windows|x64")
set_warnings("allextra")

set_rundir("bin") -- Le dossier courant lors de l'exécution des binaires (depuis VS) - c'est depuis ce dossier que les chemins commencent
set_targetdir("bin/$(plat)_$(arch)_$(mode)") -- Le dossier de sortie des binaires, les $(X) sont remplacés par les valeurs existantes (plat = windows, arch = x64 et mode = debug)

set_languages("c++17")

-- Désactivation de quelques warnings pas utiles dans notre cas avec VS
if is_plat("windows") then
    set_runtimes("MD")
    add_cxflags("/wd4251") -- Disable warning: class needs to have dll-interface to be used by clients of class blah blah blah
    add_cxflags("/wd4275") -- Disable warning: DLL-interface class 'class_1' used as base for DLL-interface blah
end

target("XEngine")
    set_kind("shared")
    add_defines("XENGINE_BUILD")
    add_headerfiles("include/XEngine/*.h", "include/XEngine/*.hpp", "include/XEngine/*.inl")
    add_includedirs("include", { public = true })
    add_files("src/XEngine/**.cpp")
    add_packages("libsdl", "libsdl_image", "nlohmann_json", "fmt", "entt", "imgui", "chipmunk2d", { public = true })
    add_packages("lz4")
    add_packages("openal-soft", "dr_wav", "libsndfile")

target("XGame")
    set_kind("binary")
    add_deps("XEngine")
    add_headerfiles("include/XGame/*.h", "include/XGame/*.hpp")
    add_files("src/XGame/**.cpp")
	add_packages("openal-soft", "dr_wav", "libsndfile")
	
target("XTest")
    set_kind("binary")
    add_deps("XEngine")
    add_headerfiles("include/XTest/*.h", "include/XTest/*.hpp")
    add_files("src/XTest/**.cpp")
    add_packages("openal-soft", "dr_wav")

target("X3D")
    set_kind("binary")
    add_deps("XEngine")
    add_headerfiles("include/X3D/*.h", "include/X3D/*.hpp")
    add_files("src/X3D/**.cpp")
    add_packages("glew")
--
-- If you want to known more usage about xmake, please see https://xmake.io
--
-- ## FAQ
--
-- You can enter the project directory firstly before building project.
--
--   $ cd projectdir
--
-- 1. How to build project?
--
--   $ xmake
--
-- 2. How to configure project?
--
--   $ xmake f -p [macosx|linux|iphoneos ..] -a [x86_64|i386|arm64 ..] -m [debug|release]
--
-- 3. Where is the build output directory?
--
--   The default output directory is `./build` and you can configure the output directory.
--
--   $ xmake f -o outputdir
--   $ xmake
--
-- 4. How to run and debug target after building project?
--
--   $ xmake run [targetname]
--   $ xmake run -d [targetname]
--
-- 5. How to install target to the system directory or other output directory?
--
--   $ xmake install
--   $ xmake install -o installdir
--
-- 6. Add some frequently-used compilation flags in xmake.lua
--
-- @code
--    -- add debug and release modes
--    add_rules("mode.debug", "mode.release")
--
--    -- add macro defination
--    add_defines("NDEBUG", "_GNU_SOURCE=1")
--
--    -- set warning all as error
--    set_warnings("all", "error")
--
--    -- set language: c99, c++11
--    set_languages("c99", "c++11")
--
--    -- set optimization: none, faster, fastest, smallest
--    set_optimize("fastest")
--
--    -- add include search directories
--    add_includedirs("/usr/include", "/usr/local/include")
--
--    -- add link libraries and search directories
--    add_links("tbox")
--    add_linkdirs("/usr/local/lib", "/usr/lib")
--
--    -- add system link libraries
--    add_syslinks("z", "pthread")
--
--    -- add compilation and link flags
--    add_cxflags("-stdnolib", "-fno-strict-aliasing")
--    add_ldflags("-L/usr/local/lib", "-lpthread", {force = true})
--
-- @endcode
--

