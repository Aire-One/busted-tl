std = "lua54"
cache = true

files[".luacheckrc"].std = "+luacheckrc"
files[".rockspec"].std = "+rockspec"

include_files = {
   "src/",
   "*.rockspec",
   "*.luacheckrc",
}
