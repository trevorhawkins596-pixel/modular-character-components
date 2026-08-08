extends Node

# Each entry is an Array[Color] for a given colorable category.
# Add/remove/reorder colors freely - the UI just reflects whatever's here.

var skin: Array[Color] = [
	Color(1.0, 0.866, 0.805, 1.0),
	Color(1.0, 0.78, 0.65),
	Color(1.0, 0.708, 0.532, 1.0),
	Color(0.87, 0.65, 0.49),
	Color(0.76, 0.53, 0.35),
	Color(0.55, 0.38, 0.25),
	Color(0.37, 0.24, 0.15),
	Color(0.22, 0.14, 0.09),
	Color.WHITE,
	Color.GRAY,
	Color.DIM_GRAY,
	Color.BLACK,
	Color.RED,
	Color.DARK_RED,
	Color.ORANGE,
	Color.DARK_ORANGE,
	Color.YELLOW,
	Color.GOLDENROD,
	Color.GREEN,
	Color.DARK_GREEN,
	Color.AQUA,
	Color.DODGER_BLUE,
	Color.BLUE,
	Color.DARK_BLUE,
	Color.PURPLE,
	Color.REBECCA_PURPLE,
	Color.HOT_PINK,
	Color.FUCHSIA,
]

var hair: Array[Color] = [
	Color(0.05, 0.05, 0.05),   # black
	Color(0.24, 0.09, 0.019),  # dark brown
	Color(0.45, 0.28, 0.13),   # medium brown
	Color(0.72, 0.52, 0.28),   # blonde
	Color(0.9, 0.85, 0.6),     # light blonde
	Color(0.55, 0.1, 0.05),    # auburn/red
	Color(0.549, 0.624, 0.766, 1.0),     # gray
	Color(1.0, 1.0, 1.0),      # white
	Color.WHITE,
	Color.GRAY,
	Color.DIM_GRAY,
	Color.BLACK,
	Color.RED,
	Color.DARK_RED,
	Color.ORANGE,
	Color.DARK_ORANGE,
	Color.YELLOW,
	Color.GOLDENROD,
	Color.GREEN,
	Color.DARK_GREEN,
	Color.AQUA,
	Color.DODGER_BLUE,
	Color.BLUE,
	Color.DARK_BLUE,
	Color.PURPLE,
	Color.REBECCA_PURPLE,
	Color.HOT_PINK,
	Color.FUCHSIA,
]

var eyebrow: Array[Color] = [
	Color(0.05, 0.05, 0.05),   # black
	Color(0.24, 0.09, 0.019),  # dark brown
	Color(0.45, 0.28, 0.13),   # medium brown
	Color(0.72, 0.52, 0.28),   # blonde
	Color(0.9, 0.85, 0.6),     # light blonde
	Color(0.55, 0.1, 0.05),    # auburn/red
	Color(0.549, 0.624, 0.766, 1.0),     # gray
	Color(1.0, 1.0, 1.0),      # white
	Color.DARK_RED,
	Color.DARK_ORANGE,
	Color.GOLDENROD,
	Color.DARK_GREEN,
]
var beard: Array[Color] =  [
	Color(0.05, 0.05, 0.05),   # black
	Color(0.24, 0.09, 0.019),  # dark brown
	Color(0.45, 0.28, 0.13),   # medium brown
	Color(0.72, 0.52, 0.28),   # blonde
	Color(0.9, 0.85, 0.6),     # light blonde
	Color(0.55, 0.1, 0.05),    # auburn/red
	Color(0.549, 0.624, 0.766, 1.0),     # gray
	Color(1.0, 1.0, 1.0),      # white
	Color.DARK_RED,
	Color.DARK_ORANGE,
	Color.GOLDENROD,
	Color.DARK_GREEN,
]
var moustache: Array[Color] =  [
	Color(0.05, 0.05, 0.05),   # black
	Color(0.24, 0.09, 0.019),  # dark brown
	Color(0.45, 0.28, 0.13),   # medium brown
	Color(0.72, 0.52, 0.28),   # blonde
	Color(0.9, 0.85, 0.6),     # light blonde
	Color(0.55, 0.1, 0.05),    # auburn/red
	Color(0.549, 0.624, 0.766, 1.0),     # gray
	Color(1.0, 1.0, 1.0),      # white
	Color.DARK_RED,
	Color.DARK_ORANGE,
	Color.GOLDENROD,
	Color.DARK_GREEN,
]

var mouth: Array[Color] = [
	Color(0.9, 0.6, 0.65),   # pink
	Color(0.85, 0.4, 0.4),   # coral
	Color(0.533, 0.32, 0.222, 1.0),
	Color(0.481, 0.275, 0.192, 1.0),
	Color(0.962, 0.436, 0.441, 1.0),   # classic red
	Color(0.8, 0.2, 0.25),   # classic red
	Color(0.6, 0.15, 0.2),   # deep red
	Color(0.4, 0.1, 0.15),   # dark maroon
	Color.HOT_PINK,
	Color.DEEP_SKY_BLUE,
	Color.REBECCA_PURPLE,
	Color.MEDIUM_PURPLE
]

var glasses: Array[Color] = [
	Color.BLACK,
	Color.DIM_GRAY,
	Color(0.549, 0.624, 0.766, 1.0), 
	Color(0.869, 0.646, 0.295, 1.0),
	Color(0.324, 0.184, 0.086, 1.0),
	Color.DARK_RED,
	Color.DARK_BLUE,
	Color.DARK_GREEN,
	Color.REBECCA_PURPLE,
]

var glasses_lens: Array[Color] = [
	Color(0.0, 0.0, 0.0, 0.608),   # dark transparent (your current default)
	Color(0.1, 0.1, 0.1, 0.85),    # near-opaque black
	Color(0.55, 0.35, 0.1, 0.55),  # amber tint, transparent
	Color(0.1, 0.3, 0.55, 0.5),    # blue tint, transparent
	Color(0.2, 0.55, 0.3, 0.5),    # green tint, transparent
	Color.BLACK,                    # fully solid black
	Color.DIM_GRAY,                 # fully solid gray
	Color(0.55, 0.1, 0.1, 1.0),    # solid red
]

var makeup: Array[Color] = [
	Color(),
	Color(0.0, 0.0, 0.0, 0.6),
	Color(0.586, 0.0, 0.0, 1.0),
	Color(0.59, 0.0, 0.0, 0.6),
	Color(1.0, 0.448, 0.726, 1.0),
	Color(1.0, 0.448, 0.726,0.6),
	Color(0.466, 0.095, 1.0, 1.0),
	Color(0.306, 0.0, 0.68, 0.6),
	Color.WHITE,
	Color.BLACK,
	Color.RED,
	Color.DARK_RED,
	Color.ORANGE,
	Color.DARK_ORANGE,
	Color.YELLOW,
	Color.GOLDENROD,
	Color.GREEN,
	Color.DARK_GREEN,
	Color.AQUA,
	Color.DODGER_BLUE,
	Color.BLUE,
	Color.DARK_BLUE,
	Color.PURPLE,
	Color.REBECCA_PURPLE,
	Color.HOT_PINK,
	Color.FUCHSIA,

]


var piercings: Array[Color] = [
	Color.GOLD,
	Color.GOLDENROD,
	Color.SILVER,
	Color(0.358, 0.5, 0.702, 1.0)
]
# Registry so the UI can look up a palette generically by string key
var palettes: Dictionary = {
	"skin": skin,
	"hair": hair,
	"eyebrow": eyebrow,
	"beard": beard,
	"moustache": moustache,
	"mouth": mouth,
	"glasses": glasses,
	"glasses_lens": glasses_lens,
	"makeup": makeup,
	"piercings": piercings,
}

func get_palette(key: String) -> Array[Color]:
	return palettes.get(key, [])
