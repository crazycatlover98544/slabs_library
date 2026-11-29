# Documentation
The following document dictates how to use the [Luanti](https://www.luanti.org/) mod _slabs_library_. To obtain a copy of it, go to [https://github.com/crazycatlover98544/slabs_library/](https://github.com/crazycatlover98544/slabs_library/).

## Functions
The following functions are exposed when this mod is loaded:

|Function|Arguments|Explanation|
|---|---|---|
|`slabs_library.create_slab(new_name, node_name)`|new_name - Name of new node; must be prefixed (before the first colon) with your mod's name / node_name - Name of node to register slab with|Registers a slab (a node which only takes up the bottom half of the node space) of the given node (node_name)|
|`slabs_library.create_stair(new_name, node_name)`|new_name - Name of new node; must be prefixed (before the first colon) with your mod's name / node_name - Name of node to register stair with|Registers a stair|
|`slabs_library.create_outer_stair(new_name, node_name)`|new_name - Name of new node; must be prefixed (before the first colon) with your mod's name / node_name - Name of node to register stair with|Registers an outer corner stair|
|`slabs_library.create_inner_stair(new_name, node_name)`|new_name - Name of new node; must be prefixed (before the first colon) with your mod's name / node_name - Name of node to register stair with|Registers an inner corner stair|
|`slabs_library.create_slab_wall(new_name, node_name)`|new_name - Name of new node; must be prefixed (before the first colon) with your mod's name / node_name - Name of node to register wall with|Registers a wall (a slab rotated to be half of the node vertically instead of horizontally)|
|`slabs_library.create_slab_top(new_name, node_name)`|new_name - Name of new node; must be prefixed (before the first colon) with your mod's name / node_name - Name of node to register slab with|Registers a top slab (a slab which takes up the top half of the node space, as opposed to the bottom half)|
|`slabs_library.create_slab_wall_thin(new_name, node_name)`|new_name - Name of new node; must be prefixed (before the first colon) with your mod's name / node_name - Name of node to register wall with|Registers a thin wall|
|`slabs_library.create_slabs_all(new_name, node_name)`|new_name - The name of the node to use as a "prefix" of sorts, which can be (and is recommend to be) the same as node_name; must be prefixed (before the first colon) with your mod's name / node_name - Name of node to register everything with|Registers everything mentioned above in this table|

## Example
If you prefer to learn by example, you may find one at the following file: [example.lua](example.lua).
