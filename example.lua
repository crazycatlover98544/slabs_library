-- Copyright (c) 2026 crazycatlover98544

-- Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

-- The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

-- You may also read these terms at the following website: https://opensource.org/license/mit

-- My GitHub account is located at https://github.com/crazycatlover98544
-- My MistWarp account is located at https://mistwarp.org/users/crazycatlover98544

-- Please note that this code is not written by an expert.
-- I am not responsible if this harms your computer.
-- (This should not harm your computer anyway)

local S = minetest.get_translator(mod_name)

minetest.register_node("slabs_library:green_node", { -- Node to use as an example
	description = S("Solid Green Block (Example for slabs_library)"),
	tiles = { "example_green_block.png" },
	groups = { building_block = 1, oddly_breakable_by_hand = 1, level = 1 },
})

-- slabs_library.create_slab("slabs_library:green_node_slab","slabs_library:green_node") -- Create a slab
-- slabs_library.create_stair("slabs_library:green_node_stair","slabs_library:green_node") -- Create a stair
-- slabs_library.create_outer_stair("slabs_library:green_node_outer_stair","slabs_library:green_node") -- Create an outer corner stair
-- slabs_library.create_inner_stair("slabs_library:green_node_inner_stair","slabs_library:green_node") -- Create an inner corner stair
-- slabs_library.create_slab_wall("slabs_library:green_node_wall","slabs_library:green_node") -- Create a wall (a vertical slab)
-- slabs_library.create_slab_top("slabs_library:green_node_slab_top","slabs_library:green_node") -- Create a top slab
-- slabs_library.create_slab_wall_thin("slabs_library:green_node_wall_thin","slabs_library:green_node") -- Create a thin wall

slabs_library.create_slabs_all("slabs_library:green_node","slabs_library:green_node") -- Create all types of slabs/stairs/walls; this will always register everything slabs_library offers, including things added on in future updates.
-- For slabs_library.create_slabs_all, the "new node" is the same id as the old one (it can differ if you so choose) because it automatically appends suffixes of the item onto it (eg. when it registers the slab, it does the new node + _slab, so if it was "mod:block", the slab would be "mod:block_slab".
