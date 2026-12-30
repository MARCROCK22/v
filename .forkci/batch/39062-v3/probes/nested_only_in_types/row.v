module main

import maps.zone

struct Row {
	cells [zone.limit]u8
	wide  [zone.limit * 2]u8
}
