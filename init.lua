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

-- Every function this mod offers has the same syntax, and it is as follows:
-- slabs_library.[function](name of new node (must be prefixed by your mod's name, like this: [mod_name]:[something]), name of original node (it will get sound data, stacking data, and other stuff from this))

local mod_path = minetest.get_modpath(minetest.get_current_modname())
local S = minetest.get_translator(mod_name)

slabs_library = {}

function slabs_library.create_slab(newnode,node_name)
    slab = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.0, 0.5}
        }
    }
    def = minetest.registered_nodes[node_name]
    minetest.register_node(newnode, {
        description = S(minetest.get_translated_string("", def.description) .. " Slab"),
        drawtype = "nodebox",
        paramtype2 = "facedir",
        sunlight_propagates = true,
        use_texture_alpha = "clip",
        groups = def.groups,
        tiles = def.tiles,
        sounds = def.sounds,
        stack_max = def.stack_max,
        node_box = slab,
        collision_box = slab,
        selection_box = slab
    })
    minetest.register_craft({
        output = newnode .. " 6",
        recipe = {
            {node_name,node_name,node_name},
        }
    })
end

function slabs_library.create_stair(newnode,node_name)
    stair = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.0, 0.5},
            {-0.5, 0.0, 0.0, 0.5, 0.5, 0.5}
        }
    }
    def = minetest.registered_nodes[node_name]
    minetest.register_node(newnode, {
        description = S(minetest.get_translated_string("", def.description) .. " Stair"),
        drawtype = "nodebox",
        paramtype2 = "facedir",
        sunlight_propagates = true,
        use_texture_alpha = "clip",
        groups = def.groups,
        tiles = def.tiles,
        sounds = def.sounds,
        stack_max = def.stack_max,
        node_box = stair,
        collision_box = stair,
        selection_box = stair
    })
    minetest.register_craft({
        output = newnode .. " 4",
        recipe = {
            {node_name,"",""},
            {node_name,node_name,""},
            {node_name,node_name,node_name}
        }
    })
    minetest.register_craft({
        output = newnode .. " 4",
        recipe = {
            {"","",node_name},
            {"",node_name,node_name},
            {node_name,node_name,node_name}
        }
    })
end

function slabs_library.create_outer_stair(newnode,node_name)
    outer_stair = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.0, 0.5},
            {0.0, 0.0, 0.0, -0.5, 0.5, 0.5}
        }
    }
    def = minetest.registered_nodes[node_name]
    minetest.register_node(newnode, {
        description = S(minetest.get_translated_string("", def.description) .. " Outer Stair"),
        drawtype = "nodebox",
        paramtype2 = "facedir",
        sunlight_propagates = true,
        use_texture_alpha = "clip",
        groups = def.groups,
        tiles = def.tiles,
        sounds = def.sounds,
        stack_max = def.stack_max,
        node_box = outer_stair,
        collision_box = outer_stair,
        selection_box = outer_stair
    })
    minetest.register_craft({
        output = newnode .. " 3",
        recipe = {
            {"",node_name,""},
            {node_name,node_name,node_name}
        }
    })
end

function slabs_library.create_inner_stair(newnode,node_name)
    inner_stair = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.0, 0.5},
            {-0.5, 0.0, 0.0, 0.5, 0.5, 0.5},
            {0.0, 0.0, 0.0, -0.5, 0.5, -0.5}
        }
    }
    def = minetest.registered_nodes[node_name]
    minetest.register_node(newnode, {
        description = S(minetest.get_translated_string("", def.description) .. " Inner Stair"),
        drawtype = "nodebox",
        paramtype2 = "facedir",
        sunlight_propagates = true,
        use_texture_alpha = "clip",
        groups = def.groups,
        tiles = def.tiles,
        sounds = def.sounds,
        stack_max = def.stack_max,
        node_box = inner_stair,
        collision_box = inner_stair,
        selection_box = inner_stair
    })
    minetest.register_craft({
        output = newnode .. " 3",
        recipe = {
            {node_name,"",node_name},
            {node_name,node_name,node_name}
        }
    })
end

function slabs_library.create_slab_wall(newnode,node_name)
    slab_b = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.5, 0.0}
        }
    }
    def = minetest.registered_nodes[node_name]
    minetest.register_node(newnode, {
        description = S(minetest.get_translated_string("", def.description) .. " Wall"),
        drawtype = "nodebox",
        paramtype2 = "facedir",
        sunlight_propagates = true,
        use_texture_alpha = "clip",
        groups = def.groups,
        tiles = def.tiles,
        sounds = def.sounds,
        stack_max = def.stack_max,
        node_box = slab_b,
        collision_box = slab_b,
        selection_box = slab_b
    })
    minetest.register_craft({
        output = newnode .. " 6",
        recipe = {
            {node_name},
            {node_name},
            {node_name}
        }
    })
end

function slabs_library.create_slab_top(newnode,node_name)
    slab_c = {
        type = "fixed",
        fixed = {
            {-0.5, 0.0, -0.5, 0.5, 0.5, 0.5}
        }
    }
    def = minetest.registered_nodes[node_name]
    minetest.register_node(newnode, {
        description = S(minetest.get_translated_string("", def.description) .. " Top Slab"),
        drawtype = "nodebox",
        paramtype2 = "facedir",
        sunlight_propagates = true,
        use_texture_alpha = "clip",
        groups = def.groups,
        tiles = def.tiles,
        sounds = def.sounds,
        stack_max = def.stack_max,
        node_box = slab_c,
        collision_box = slab_c,
        selection_box = slab_c
    })
    minetest.register_craft({
        output = newnode .. " 6",
        recipe = {
            {"",node_name,""},
            {node_name,"",node_name}
        }
    })
end

function slabs_library.create_slab_wall_thin(newnode,node_name)
    slab_d = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.5, -0.4}
        }
    }
    def = minetest.registered_nodes[node_name]
    minetest.register_node(newnode, {
        description = S(minetest.get_translated_string("", def.description) .. " Thin Wall"),
        drawtype = "nodebox",
        paramtype2 = "facedir",
        sunlight_propagates = true,
        use_texture_alpha = "clip",
        groups = def.groups,
        tiles = def.tiles,
        sounds = def.sounds,
        stack_max = def.stack_max,
        node_box = slab_d,
        collision_box = slab_d,
        selection_box = slab_d
    })
    minetest.register_craft({
        output = newnode .. " 8",
        recipe = {
            {node_name},
            {node_name}
        }
    })
end

function slabs_library.create_slabs_all(newnode,node_name)
    slabs_library.create_slab(newnode .. "_slab",node_name)
    slabs_library.create_stair(newnode .. "_stair",node_name)
    slabs_library.create_outer_stair(newnode .. "_outer_stair",node_name)
    slabs_library.create_inner_stair(newnode .. "_inner_stair",node_name)
    slabs_library.create_slab_wall(newnode .. "_wall",node_name)
    slabs_library.create_slab_wall_thin(newnode .. "_wall_thin",node_name)
    slabs_library.create_slab_top(newnode .. "_slab_top",node_name)
end

dofile(mod_path .. "/example.lua") -- Comment this out if you do not want the example node to be registered
