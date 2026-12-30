module user

import draw.room


pub fn text() string {
	row := [room.limit]int{init: index}
	run := fn [row] () int {
		return row.len + row[1]
	}
	s := run().str()
	return s
}
